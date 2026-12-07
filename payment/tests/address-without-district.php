<?php
declare(strict_types=1);

// Isolated fixture matching the address columns in webbansach (3).sql.
$db = new PDO('sqlite::memory:', null, null, [PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION]);
function connectdb(): PDO { global $db; return $db; }
require dirname(__DIR__, 2).'/user/model/thongtinnhanhang.php';
require dirname(__DIR__, 2).'/user/model/address_catalog.php';
$db->exec('CREATE TABLE thongtinnhanhang (
    iddiachi INTEGER PRIMARY KEY AUTOINCREMENT, idkhachhang INTEGER NOT NULL,
    thanhpho TEXT NOT NULL, xa TEXT NOT NULL, diachi_chitiet TEXT NOT NULL,
    hotenNgNhan TEXT NOT NULL, sdtNgNhan TEXT NOT NULL, emailNgNhan TEXT,
    trangthai INTEGER DEFAULT 0
)');
function expectAddress(bool $condition, string $message): void {
    if (!$condition) throw new RuntimeException($message);
}
$city='Thành phố Hà Nội'; $ward='Phường Ba Đình';
expectAddress(validShippingRegion(['thanhpho'=>$city,'xa'=>$ward]), 'Valid two-level address rejected');
expectAddress(!validShippingRegion(['thanhpho'=>$city,'xa'=>'Invalid ward']), 'Invalid ward accepted');
expectAddress(!validShippingRegion(['thanhpho'=>$city]), 'Missing ward accepted');
$legacy=['thanhpho'=>'Hồ Chí Minh','xa'=>'Phường Bến Nghé'];
expectAddress(validShippingRegion($legacy,$legacy), 'Existing address must stay editable');
$id=addThongTinNhanHang(1,$city,$ward,'12 Test','Test Customer','0901234567','');
expectAddress($id!==false, 'Cannot insert without district');
$address=getDataThongTinNhanHangByID($id);
expectAddress($address!==null && $address['xa']===$ward && !array_key_exists('huyen',$address), 'Cannot read address without district');
expectAddress(count(getDataByIdKhachHang(1))===1, 'Cannot list addresses');
expectAddress((bool)updateThongTinNhanHangByIdDiaChi($id,$city,$ward,'34 Test','Updated Customer','0907654321','',0), 'Cannot edit address');
expectAddress((bool)updateThongTinNhanHangByIdDiaChi($id,$city,$ward,'34 Test','Updated Customer','0907654321','',1), 'Cannot set default address');
$address=getDataThongTinNhanHangByID($id);
expectAddress((int)$address['trangthai']===1 && $address['hotenNgNhan']==='Updated Customer', 'Default or edited fields not saved');
expectAddress((bool)deleteThongTinNhanHangByIdDiaChi($id), 'Cannot delete address');
expectAddress(getDataThongTinNhanHangByID($id)===null, 'Deleted address still returned');
echo "PASS: address validation, insert, read, edit, default and delete without district; SQLite only.\n";
