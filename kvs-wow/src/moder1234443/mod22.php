// file: process.php
<?php
$host = 'localhost';
$db = 'freepornvideos_kvs';
$user = 'freepornvideos_kvs';
$pass = 'Esai5pais9Oo';

$pdo = new PDO("mysql:host=$host;dbname=$db;charset=utf8", $user, $pass);

if ($_SERVER['REQUEST_METHOD'] == 'POST') {
    $ok_ids = $_POST['ok'];
    $delete_ids = $_POST['delete'];

    file_put_contents('ok.txt', implode("\n", $ok_ids) . PHP_EOL, FILE_APPEND);
    file_put_contents('delete.txt', implode("\n", $delete_ids) . PHP_EOL, FILE_APPEND);
    echo 'Success';

    $processedGroup = $_POST['group_key'];
    file_put_contents('processed_groups.txt', $processedGroup . "\n", FILE_APPEND);
    exit();
}

$processedGroups = file_exists('processed_groups.txt')
    ? explode("\n", trim(file_get_contents('processed_groups.txt')))
    : [];

$query = "
    SELECT ktvs_videos.video_id, ktvs_videos.title, ktvs_videos.content_source_id
    FROM ktvs_videos
    INNER JOIN (
        SELECT title, content_source_id
        FROM ktvs_videos
        GROUP BY title, content_source_id
        HAVING COUNT(*) > 1
    ) as duplicates
    ON ktvs_videos.title = duplicates.title AND ktvs_videos.content_source_id = duplicates.content_source_id
    ORDER BY ktvs_videos.title, ktvs_videos.content_source_id, ktvs_videos.video_id
";

$statement = $pdo->prepare($query);
$statement->execute();
$videos = $statement->fetchAll(PDO::FETCH_ASSOC);
$groups = [];
foreach ($videos as $video) {
    $key = strtolower($video['title']) . '-' . $video['content_source_id'];
    $groups[$key][] = $video;
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Video Management</title>
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
</head>
<body>

<?php foreach ($groups as $key => $group) : ?>
    <?php if (in_array($key, $processedGroups)) continue; // пропуск обработанных групп ?>
    <hr>
    <form class="video-group" data-group-key="<?php echo $key; ?>">
        <?php foreach ($group as $video) : ?>
            <div class="video">
                <img src="https://img.freepornvideos.xxx/<?php echo floor($video['video_id'] / 1000) * 1000; ?>/<?php echo $video['video_id']; ?>/180x135/1.jpg?v=1.jpg" alt="Video Image" loading="lazy">
                <img src="https://img.freepornvideos.xxx/<?php echo floor($video['video_id'] / 1000) * 1000; ?>/<?php echo $video['video_id']; ?>/180x135/2.jpg?v=1.jpg" alt="Video Image" loading="lazy">
                <img src="https://img.freepornvideos.xxx/<?php echo floor($video['video_id'] / 1000) * 1000; ?>/<?php echo $video['video_id']; ?>/180x135/3.jpg?v=1.jpg" alt="Video Image" loading="lazy">
                <img src="https://img.freepornvideos.xxx/<?php echo floor($video['video_id'] / 1000) * 1000; ?>/<?php echo $video['video_id']; ?>/180x135/4.jpg?v=1.jpg" alt="Video Image" loading="lazy">
                <img src="https://img.freepornvideos.xxx/<?php echo floor($video['video_id'] / 1000) * 1000; ?>/<?php echo $video['video_id']; ?>/180x135/5.jpg?v=1.jpg" alt="Video Image" loading="lazy">
                <img src="https://img.freepornvideos.xxx/<?php echo floor($video['video_id'] / 1000) * 1000; ?>/<?php echo $video['video_id']; ?>/180x135/6.jpg?v=1.jpg" alt="Video Image" loading="lazy">
                <img src="https://img.freepornvideos.xxx/<?php echo floor($video['video_id'] / 1000) * 1000; ?>/<?php echo $video['video_id']; ?>/180x135/7.jpg?v=1.jpg" alt="Video Image" loading="lazy">
                <input type="checkbox" name="keep-<?php echo $video['title']; ?>" value="<?php echo $video['video_id']; ?>"> Keep
                <input type="checkbox" name="delete-<?php echo $video['title']; ?>" value="<?php echo $video['video_id']; ?>"> Delete
                <span><?php echo $video['title']; ?> (<?php echo $video['video_id']; ?>)</span>
            </div>
        <?php endforeach; ?>
        <button type="button" class="submit-button">Submit</button>
    </form>
<?php endforeach; ?>

<button id="submit-button">Submit</button>

<script>
    $('.submit-button').click(function() {
        var form = $(this).closest('form');
        var groupKey = form.data('group-key');
        var ok_ids = [];
        var delete_ids = [];
        form.find('input[type="checkbox"]:checked').each(function() {
            var name = $(this).attr('name');
            var value = $(this).val();
            if (name.startsWith('keep')) {
                ok_ids.push(value);
            } else if (name.startsWith('delete')) {
                delete_ids.push(value);
            }
        });

        $.post('mod22.php', { ok: ok_ids, delete: delete_ids, group_key: groupKey }, function(response) {
            alert(response);
            form.remove();  // удалить форму после успешной обработки
        });
    });
</script>

</body>
</html>