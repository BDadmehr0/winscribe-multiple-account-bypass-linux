# VPN Bypass — Linux Port

حذف رکورد محلی «اکانت رایگان منقضی‌شده» در Windscribe تا از خطای تشخیص چنداکانتی جلوگیری شود.

## نصب

```bash
chmod +x clear-account-record-linux.sh
```

## استفاده

```bash
# اجرای معمولی (با پشتیبان‌گیری)

./clear-account-record-linux.sh

# بستن Windscribe قبل از پاک‌سازی (توصیه‌شده)
./clear-account-record-linux.sh -KillClient

# بدون پشتیبان‌گیری
./clear-account-record-linux.sh -NoBackup

# تعیین مسیر پشتیبان
./clear-account-record-linux.sh -BackupDir ~/windscribe-backups

# راهنما
./clear-account-record-linux.sh -h
```

## مسیر فایل تنظیمات

```text
${XDG_CONFIG_HOME:-$HOME/.config}/Windscribe/location.conf
```

اگر پیدا نشد:

```bash
find "$HOME" -name location.conf 2>/dev/null | grep -i windscribe
```


## پشتیبان‌گیری

به‌صورت پیش‌فرض در `./backups/` با نام `location.conf.YYYYMMDD-HHMMSS.bak`.

> ⚠️ فایل پشتیبان ممکن است حاوی اطلاعات رمزنگاری‌شده حساب باشد؛ در جای امن نگهداری کنید.


## اعتبار و مجوز

- ایده و منطق اصلی از [Alirezaaliniya/vpn-bypass](https://github.com/Alirezaaliniya/vpn-bypass/tree/main).
- این پورت غیررسمی است؛ برای مجوز به پروژه اصلی مراجعه کنید.
- نرم‌افزار «همان‌گونه که هست» ارائه می‌شود.
