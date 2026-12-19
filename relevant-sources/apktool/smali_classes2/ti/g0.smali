.class public abstract Lti/g0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/List;

.field public static final b:Ljava/util/List;

.field public static final c:Ljava/util/List;

.field public static final d:Ljava/util/List;

.field public static final e:Ljava/util/List;

.field public static final f:Ljava/util/List;

.field public static final g:[Ljava/lang/String;

.field public static final h:[Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 16

    const-string v0, "0,com.samsung.android.messaging"

    const-string v1, "4,com.google.android.youtube;com.sec.android.app.sbrowser"

    const-string v2, "0,com.google.android.youtube"

    const-string v3, "0,com.android.chrome"

    const-string v4, "0,com.google.android.apps.tachyon"

    filled-new-array {v0, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    sput-object v5, Lti/g0;->a:Ljava/util/List;

    const-string v5, "0,com.samsung.android.app.notes"

    filled-new-array {v5, v1, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    sput-object v1, Lti/g0;->b:Ljava/util/List;

    const-string v1, "4,com.samsung.android.messaging;com.sec.android.app.camera;com.sec.android.app.myfiles"

    const-string v4, "4,com.sec.android.app.sbrowser;com.samsung.android.app.notes"

    filled-new-array {v1, v4, v2, v3, v5}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    sput-object v2, Lti/g0;->c:Ljava/util/List;

    const-string v2, "0,com.sec.android.gallery3d"

    const-string v3, "0,com.sec.android.app.sbrowser"

    const-string v6, "0,com.sec.android.app.popupcalculator"

    filled-new-array {v5, v4, v2, v3, v6}, [Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v7

    sput-object v7, Lti/g0;->d:Ljava/util/List;

    filled-new-array {v0, v4, v2, v3, v6}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lti/g0;->e:Ljava/util/List;

    filled-new-array {v1, v4, v2, v3, v5}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lti/g0;->f:Ljava/util/List;

    const-string v1, "com.sec.android.app.popupcalculator/com.sec.android.app.popupcalculator.Calculator"

    const-string v2, "com.sec.android.gallery3d/com.samsung.android.gallery.app.activity.GalleryActivity"

    const-string v3, "com.samsung.android.calendar/com.samsung.android.app.calendar.activity.MainActivity"

    const-string v4, "com.android.settings/com.android.settings.Settings"

    const-string v5, "com.sec.android.app.clockpackage/com.sec.android.app.clockpackage.ClockPackage"

    const-string v6, "com.sec.android.app.myfiles/com.sec.android.app.myfiles.ui.MainActivity"

    const-string v7, "com.samsung.android.app.notes/com.samsung.android.app.notes.memolist.MemoListActivity"

    const-string v8, "com.sec.android.app.shealth/com.samsung.android.app.shealth.home.HomeMainActivity"

    const-string v9, "com.sec.android.app.sbrowser/com.sec.android.app.sbrowser.SBrowserMainActivity"

    const-string v10, "com.sec.android.app.camera/com.sec.android.app.camera.Camera"

    const-string v11, "com.samsung.android.app.contacts/com.samsung.android.contacts.contactslist.PeopleActivity"

    const-string v12, "com.samsung.android.messaging/com.android.mms.ui.ConversationComposer"

    const-string v13, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    const-string v14, "com.google.android.gm/com.google.android.gm.ConversationListActivityGmail"

    const-string v15, "com.samsung.android.dialer/com.samsung.android.dialer.DialtactsActivity"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lti/g0;->g:[Ljava/lang/String;

    const-string v1, "com.sec.android.app.popupcalculator/com.sec.android.app.popupcalculator.Calculator"

    const-string v2, "com.sec.android.gallery3d/com.samsung.android.gallery.app.activity.GalleryActivity"

    const-string v3, "com.samsung.android.calendar/com.samsung.android.app.calendar.activity.MainActivity"

    const-string v4, "com.android.settings/com.android.settings.Settings"

    const-string v5, "com.sec.android.app.clockpackage/com.sec.android.app.clockpackage.ClockPackage"

    const-string v6, "com.sec.android.app.myfiles/com.sec.android.app.myfiles.ui.ForMyFilesAppIconInHomeScreenActivity"

    const-string v7, "com.samsung.android.app.notes/com.samsung.android.app.notes.memolist.MemoListActivity"

    const-string v8, "com.sec.android.app.shealth/com.samsung.android.app.shealth.home.HomeMainActivity"

    const-string v9, "com.sec.android.app.sbrowser/com.sec.android.app.sbrowser.SBrowserMainActivity"

    const-string v10, "com.sec.android.app.camera/com.sec.android.app.camera.Camera"

    const-string v11, "com.samsung.android.app.contacts/com.samsung.android.contacts.contactslist.PeopleActivity"

    const-string v12, "com.samsung.android.messaging/com.android.mms.ui.ConversationComposer"

    const-string v13, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    const-string v14, "com.google.android.gm/com.google.android.gm.ConversationListActivityGmail"

    const-string v15, "com.samsung.android.dialer/com.samsung.android.dialer.DialtactsActivity"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lti/g0;->h:[Ljava/lang/String;

    return-void
.end method
