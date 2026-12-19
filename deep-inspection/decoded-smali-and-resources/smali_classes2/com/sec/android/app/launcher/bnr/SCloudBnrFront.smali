.class public final Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;
.super Lil/b;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/sec/android/app/launcher/bnr/SCloudBnrFront$a;
    }
.end annotation


# instance fields
.field private final backupListener:Lil/c;

.field private final honeySpaceComponentManager$delegate:Lmm/d;

.field private final restoreListener:Lil/e;

.field private final tag:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lil/b;-><init>()V

    const-string v0, "SCloudBnrFront"

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->tag:Ljava/lang/String;

    new-instance v0, Lcom/sec/android/app/launcher/bnr/a;

    invoke-direct {v0, p0}, Lcom/sec/android/app/launcher/bnr/a;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->honeySpaceComponentManager$delegate:Lmm/d;

    new-instance v0, Lil/c;

    invoke-direct {v0, p0}, Lil/c;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->backupListener:Lil/c;

    new-instance v0, Lil/e;

    invoke-direct {v0, p0}, Lil/e;-><init>(Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;)V

    iput-object v0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->restoreListener:Lil/e;

    return-void
.end method

.method public static final synthetic access$getHoneySpaceComponentManager(Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;)Lq8/g;
    .locals 0

    invoke-direct {p0}, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->getHoneySpaceComponentManager()Lq8/g;

    move-result-object p0

    return-object p0
.end method

.method private final getHoneySpaceComponentManager()Lq8/g;
    .locals 0

    iget-object p0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->honeySpaceComponentManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lq8/g;

    return-object p0
.end method


# virtual methods
.method public backup(Landroid/content/Context;Landroid/os/ParcelFileDescriptor;Lih/a;)V
    .locals 7

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Not support front backup."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-interface {p3, p0}, Lih/a;->d(Z)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lil/b;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v2

    const-string v3, "[onReceive]"

    const/4 v4, 0x0

    const/16 v5, 0x8

    const/4 v6, 0x0

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v6}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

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

    iget-object p1, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->backupListener:Lil/c;

    sget-object v1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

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

    iget-object p0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->tag:Ljava/lang/String;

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
    .locals 9

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "file"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "listener"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string p1, "Not support front restore."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p3, v1}, Lih/a;->d(Z)V

    return-void

    :cond_0
    invoke-virtual {p0}, Lil/b;->getScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v4

    const-string v5, "[onReceive]"

    const/4 v6, 0x0

    const/16 v7, 0x8

    const/4 v8, 0x0

    move-object v2, p0

    move-object v3, p1

    invoke-static/range {v2 .. v8}, Lcom/honeyspace/common/log/LogTagBuildersKt;->infoToFile$default(Lcom/honeyspace/common/log/LogTag;Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Ljava/lang/String;Lkotlinx/coroutines/CoroutineDispatcher;ILjava/lang/Object;)V

    invoke-virtual {p0, p1}, Lil/b;->setContext(Landroid/content/Context;)V

    invoke-virtual {p0, p3}, Lil/b;->setListener(Lih/a;)V

    invoke-virtual {p0, p2}, Lil/b;->setFile(Landroid/os/ParcelFileDescriptor;)V

    sget-object p2, Lil/b;->Companion:Lil/a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p2, 0x0

    invoke-static {p2}, Lil/b;->access$setRestoreCoverWithMain$cp(Z)V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p2

    invoke-virtual {p2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p2

    const-string v0, "/BackupRestore"

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "/homescreen_front.exml"

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "/restore"

    invoke-static {p2, v2}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0}, Lil/b;->getStorageHelper()Lj8/f1;

    move-result-object v2

    invoke-virtual {v2, p2}, Lj8/f1;->b(Ljava/lang/String;)V

    sget-object v2, Lcom/honeyspace/common/utils/BnrUtils;->INSTANCE:Lcom/honeyspace/common/utils/BnrUtils;

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/BnrUtils;->onPrepared()V

    invoke-virtual {p0, v0}, Lil/b;->makeRestoreZipFile(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    invoke-virtual {p0, v0, p2}, Lil/b;->unzip(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj8/k0;

    invoke-direct {v0, p1}, Lj8/k0;-><init>(Landroid/content/Context;)V

    iget-object p0, p0, Lcom/sec/android/app/launcher/bnr/SCloudBnrFront;->restoreListener:Lil/e;

    sget-object p1, Lcom/honeyspace/sdk/database/field/DisplayType;->COVER:Lcom/honeyspace/sdk/database/field/DisplayType;

    invoke-virtual {v0, p2, p0, p1}, Lj8/k0;->b(Ljava/lang/String;Lj8/i;Lcom/honeyspace/sdk/database/field/DisplayType;)V

    invoke-interface {p3, v1}, Lih/a;->d(Z)V

    return-void
.end method
