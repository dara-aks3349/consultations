<?php
require 'db.php';

if (!isset($_SESSION['user_id']) || $_SESSION['role'] != 'student') {
    die("
        <div style='text-align: center; margin-top: 100px; font-family: Arial, sans-serif;'>
            <h1 style='font-size: 32px; color: #c94a4a; margin-bottom: 20px;'>Доступ разрешен только студентам</h1>
            <p style='font-size: 18px; margin-bottom: 30px; color: #555;'>Эта страница доступна только для учетных записей студентов.</p>
            <a href='index.php' style='display: inline-block; padding: 12px 24px; background-color: #5a9e6f; color: white; text-decoration: none; border-radius: 8px; font-size: 16px;'>Вернуться на главную</a>
        </div>
    ");
}

$slot_id = $_GET['slot_id'] ?? null;
if (!$slot_id) die("Не выбран слот.");

$stmt = $pdo->prepare("SELECT s.*, u.full_name as teacher_name FROM slots s JOIN users u ON s.teacher_id = u.id WHERE s.id = ?");
$stmt->execute([$slot_id]);
$slot = $stmt->fetch(PDO::FETCH_ASSOC);
if (!$slot) {
    die("
        <div style='text-align: center; margin-top: 100px; font-family: Arial, sans-serif;'>
            <h1 style='font-size: 32px; color: #c94a4a; margin-bottom: 20px;'>Запись не найдена</h1>
            <p style='font-size: 18px; margin-bottom: 30px; color: #555;'>Возможно, эта консультация была удалена или ссылка неверна.</p>
            <a href='index.php' style='display: inline-block; padding: 12px 24px; background-color: #5a9e6f; color: white; text-decoration: none; border-radius: 8px; font-size: 16px;'>Вернуться к списку консультаций</a>
        </div>
    ");
}

$error = '';
$success = '';

// УДАЛЕНИЕ
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['delete_appointment'])) {
    $delete = $pdo->prepare("DELETE FROM appointments WHERE slot_id = ? AND student_id = ?");
    $delete->execute([$slot_id, $_SESSION['user_id']]);
    header("Location: index.php");
    exit;
}

// РЕДАКТИРОВАНИЕ
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['edit_appointment'])) {
    $new_topic = trim($_POST['topic'] ?? '');
    if (empty($new_topic)) {
        $error = "Укажите тему обращения";
    } else {
        $update = $pdo->prepare("UPDATE appointments SET topic = ? WHERE slot_id = ? AND student_id = ?");
        $update->execute([$new_topic, $slot_id, $_SESSION['user_id']]);
        $success = "Тема обращения успешно обновлена!";
    }
}

// СОЗДАНИЕ
if ($_SERVER['REQUEST_METHOD'] == 'POST' && isset($_POST['create_appointment'])) {
    $topic = trim($_POST['topic'] ?? '');
    if (empty($topic)) {
        $error = "Укажите тему обращения";
    } elseif (strtotime($slot['start_time']) < time()) {
        $error = "Ошибка: Запись на прошедшее время запрещена";
    } else {
        try {
            $insert = $pdo->prepare("INSERT INTO appointments (slot_id, student_id, topic) VALUES (?, ?, ?)");
            $insert->execute([$slot_id, $_SESSION['user_id'], $topic]);
            $success = "Вы успешно записаны на консультацию!";
        } catch (PDOException $e) {
            if ($e->getCode() == 23000) $error = "Ошибка: Этот интервал уже занят другим студентом!";
            else $error = "Ошибка при записи.";
        }
    }
}

// Получаем существующую запись, если она есть
$check = $pdo->prepare("SELECT id, topic FROM appointments WHERE slot_id = ? AND student_id = ?");
$check->execute([$slot_id, $_SESSION['user_id']]);
$existing_app = $check->fetch();
?>
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <title>Запись на консультацию</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>
    <div class="container">
        <a href="index.php" class="back-link">&larr; Вернуться к списку</a>
        <h1>Запись на консультацию</h1>

        <div class="card">
            <h2><?= htmlspecialchars($slot['subject']) ?></h2>
            <p><strong>Преподаватель:</strong> <?= htmlspecialchars($slot['teacher_name']) ?></p>
            <p><strong>Дата и время:</strong> <?= date('d.m.Y H:i', strtotime($slot['start_time'])) ?></p>

            <?php if ($success): ?><div class="alert alert-success"><?= $success ?></div><?php endif; ?>
            <?php if ($error): ?><div class="alert alert-error"><?= $error ?></div><?php endif; ?>

            <?php if ($existing_app): ?>
                <hr style="margin: 20px 0; border: 0; border-top: 1px solid #eee;">
                <h3>Ваша запись</h3>
                <p><strong>Тема:</strong> <?= htmlspecialchars($existing_app['topic']) ?></p>
                
                <!-- Кнопка для показа формы -->
                <button type="button" id="btn-show-edit" class="btn btn-large" onclick="document.getElementById('edit-form').style.display='block'; this.style.display='none';" style="margin-top: 15px;">Редактировать запись</button>
                
                <!-- Сама форма редактирования (скрыта по умолчанию) -->
                <div id="edit-form" style="display: none; margin-top: 20px; padding-top: 20px; border-top: 1px dashed #ccc;">
                    <form method="POST" class="booking-form">
                        <div class="form-group">
                            <label>Изменить тему обращения</label>
                            <textarea name="topic" rows="3"><?= htmlspecialchars($existing_app['topic']) ?></textarea>
                        </div>
                        <button type="submit" name="edit_appointment" class="btn btn-large">Сохранить изменения</button>
                        <button type="button" class="btn" style="background-color: #bdc3c7; margin-top: 10px;" onclick="document.getElementById('edit-form').style.display='none'; document.getElementById('btn-show-edit').style.display='inline-block';">Отмена</button>
                    </form>
                </div>

                <!-- Кнопка удаления -->
                <form method="POST" onsubmit="return confirm('Вы уверены, что хотите отменить запись?');" style="margin-top: 20px;">
                    <button type="submit" name="delete_appointment" class="btn" style="background-color: #e74c3c; width: 100%;">Отменить запись</button>
                </form>
            <?php else: ?>
                <!-- Блок создания -->
                <form method="POST" class="booking-form">
                    <div class="form-group">
                        <label for="topic">Тема обращения <span class="required">*</span></label>
                        <textarea id="topic" name="topic" rows="3" required></textarea>
                    </div>
                    <button type="submit" name="create_appointment" class="btn btn-large">Подтвердить запись</button>
                </form>
            <?php endif; ?>
        </div>
    </div>
</body>
</html>