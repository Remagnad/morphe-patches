.class public final Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;
.super Lil/b;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/launcher/bnr/SCloudBnrMain$a;
    }
.end annotation


# static fields
.field public static final Companion:Lil/f;

.field private static final RESTORE_FRONT_CHECKING_TIME:J = 0xbb8L


# instance fields
.field private final backupListener:Lil/g;

.field private final honeySpaceComponentManager$delegate:Lmm/d;

.field private final restoreListener:Lil/j;

.field private restorePath:Ljava/lang/String;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lil/f;

    invoke-direct {v0}, Lil/f;-><init>()V

    sput-object v0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->Companion:Lil/f;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lil/b;-><init>()V

    const-string v0, "SCloudBnrMain"

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->tag:Ljava/lang/String;

    new-instance v0, Lcom/sec/android/app/launcher/bnr/b;

    invoke-direct {v0, p0}, Lcom/sec/android/app/launcher/bnr/b;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->honeySpaceComponentManager$delegate:Lmm/d;

    new-instance v0, Lil/g;

    invoke-direct {v0, p0}, Lil/g;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->backupListener:Lil/g;

    new-instance v0, Lil/j;

    invoke-direct {v0, p0}, Lil/j;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restoreListener:Lil/j;

    return-void
.end method

.method public static final synthetic access$getHoneySpaceComponentManager(Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;)Lq8/g;
    .locals 0

    invoke-direct {p0}, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->getHoneySpaceComponentManager()Lq8/g;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$restoreCoverWithMain(Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;)V
    .locals 0

    invoke-direct {p0}, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restoreCoverWithMain()V

    return-void
.end method

.method private final getHoneySpaceComponentManager()Lq8/g;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->honeySpaceComponentManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq8/g;

    return-object p0
.end method

.method private final restoreCoverWithMain()V
    .locals 3

    new-instance v0, Lj8/k0;

    invoke-virtual {p0}, Lil/b;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lj8/k0;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restorePath:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object p0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restoreListener:Lil/j;

    sget-object v2, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v0, v1, p0, v2}, Lj8/k0;->b(Ljava/lang/String;Lj8/i;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    return-void

    :cond_0
    const-string p0, "restorePath"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method


# virtual methods
.method public backup(Landroid/content/Context;Landroid/os/ParcelFileDescriptor;Lih/a;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lil/b;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const-string v4, "[onReceive]"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Lil/b;->setContext(Landroid/content/Context;)V

    invoke-virtual {p0, p3}, Lil/b;->setListener(Lih/a;)V

    invoke-virtual {p0, p2}, Lil/b;->setFile(Landroid/os/ParcelFileDescriptor;)V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    const-string p3, "/BackupRestore"

    invoke-static {p2, p3}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "/restore"

    invoke-static {p2, p3}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p0}, Lil/b;->getStorageHelper()Lj8/f1;

    move-result-object v0

    invoke-virtual {v0, p3}, Lj8/f1;->b(Ljava/lang/String;)V

    sget-object p3, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {p3}, Lcom/honeyspace/common/utils/BnrUtils;->onPrepared()V

    invoke-virtual {p0}, Lil/b;->getStorageHelper()Lj8/f1;

    move-result-object v0

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Lj8/f1;->a(Ljava/io/File;)V

    new-instance v0, Lj8/k0;

    invoke-direct {v0, p1}, Lj8/k0;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->backupListener:Lil/g;

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v0, p2, p1, v1}, Lj8/k0;->a(Ljava/lang/String;Lj8/i;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    invoke-virtual {p0}, Lil/b;->getStorageHelper()Lj8/f1;

    move-result-object p0

    invoke-virtual {p0, p2}, Lj8/f1;->b(Ljava/lang/String;)V

    invoke-virtual {p3}, Lcom/honeyspace/common/utils/BnrUtils;->onCompleted()V

    return-void
.end method

.method public getDescription(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f130054

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "context.resources.getString(R.string.app_name)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public getLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f130054

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "context.resources.getString(R.string.app_name)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public isEnableBackup(Landroid/content/Context;)Z
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public isSupportBackup(Landroid/content/Context;)Z
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x1

    return p0
.end method

.method public restore(Landroid/content/Context;Landroid/os/ParcelFileDescriptor;Lih/a;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lil/b;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v3

    const-string v4, "[onReceive]"

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v7, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-static/range {v1 .. v7}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Lil/b;->setContext(Landroid/content/Context;)V

    invoke-virtual {p0, p3}, Lil/b;->setListener(Lih/a;)V

    invoke-virtual {p0, p2}, Lil/b;->setFile(Landroid/os/ParcelFileDescriptor;)V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    const-string v0, "/BackupRestore"

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "/homescreen.exml"

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "/restore"

    invoke-static {p2, v1}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restorePath:Ljava/lang/String;

    invoke-virtual {p0}, Lil/b;->getStorageHelper()Lj8/f1;

    move-result-object p2

    iget-object v1, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restorePath:Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "restorePath"

    if-eqz v1, :cond_3

    invoke-virtual {p2, v1}, Lj8/f1;->b(Ljava/lang/String;)V

    sget-object p2, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {p2}, Lcom/honeyspace/common/utils/BnrUtils;->onPrepared()V

    invoke-virtual {p0, v0}, Lil/b;->makeRestoreZipFile(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    iget-object p2, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restorePath:Ljava/lang/String;

    if-eqz p2, :cond_2

    invoke-virtual {p0, v0, p2}, Lil/b;->unzip(Ljava/lang/String;Ljava/lang/String;)V

    new-instance p2, Lj8/k0;

    invoke-direct {p2, p1}, Lj8/k0;-><init>(Landroid/content/Context;)V

    iget-object p1, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restorePath:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrMain;->restoreListener:Lil/j;

    sget-object v0, Lcom/honeyspace/sdk/database/field/DisplayType;->MAIN:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {p2, p1, p0, v0}, Lj8/k0;->b(Ljava/lang/String;Lj8/i;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    const/4 p0, 0x1

    invoke-interface {p3, p0}, Lih/a;->d(Z)V

    return-void

    :cond_1
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_2
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2

    :cond_3
    invoke-static {v3}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v2
.end method
