.class public final Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager$Companion;
    }
.end annotation


# static fields
.field private static final CLS_NAME_GALLERY:Ljava/lang/String; = "com.samsung.android.gallery.app.activity.external.GalleryExternalActivity"

.field public static final Companion:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager$Companion;

.field private static final PKG_NAME_GALLERY:Ljava/lang/String; = "com.sec.android.gallery3d"


# instance fields
.field private final mContext:Landroid/content/Context;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->Companion:Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "mContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->mContext:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final getContactsEngine(Ljava/lang/String;)Lg9/f0;
    .locals 3

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;-><init>(Landroid/content/Context;)V

    const-string v1, "com.samsung.android.app.contacts"

    invoke-virtual {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;->getActiveSearchableFor(Ljava/lang/String;)Lf9/c1;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Lg9/x2;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "mContext.contentResolver"

    invoke-static {p0, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v1, v0, p1, p0}, Lg9/x2;-><init>(Lf9/c1;Ljava/lang/String;Landroid/content/ContentResolver;)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return-object v1
.end method

.method public final getGalleryEngine(Ljava/lang/String;)Lg9/f0;
    .locals 4

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;

    iget-object v1, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;-><init>(Landroid/content/Context;)V

    const-string v1, "com.sec.android.gallery3d"

    invoke-virtual {v0, v1}, Lcom/honeyspace/search/plugin/honeyboard/datamodel/BeeSearchableManager;->getActiveSearchableFor(Ljava/lang/String;)Lf9/c1;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "getGalleryEngine - "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    if-eqz v0, :cond_0

    iget-object v1, v0, Lf9/c1;->i:Landroid/app/SearchableInfo;

    if-eqz v1, :cond_0

    new-instance v2, Lg9/y2;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->mContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v3, "mContext.contentResolver"

    invoke-static {p0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v2, v0, p1, v1, p0}, Lg9/y2;-><init>(Lf9/c1;Ljava/lang/String;Landroid/app/SearchableInfo;Landroid/content/ContentResolver;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    return-object v2
.end method

.method public final getMelonEngine(Ljava/lang/String;)Lg9/f0;
    .locals 0

    const-string p0, "keyword"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lg9/l2;

    invoke-direct {p0, p1}, Lg9/l2;-><init>(Ljava/lang/String;)V

    return-object p0
.end method

.method public final getNetflixEngine(Ljava/lang/String;)Lg9/f0;
    .locals 2

    const-string v0, "keyword"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lg9/q2;

    new-instance v1, Lf9/l0;

    iget-object p0, p0, Lcom/honeyspace/search/plugin/honeyboard/PluginHoneyBoardDataListManager;->mContext:Landroid/content/Context;

    invoke-direct {v1, p0}, Lf9/l0;-><init>(Landroid/content/Context;)V

    invoke-direct {v0, p1, v1}, Lg9/q2;-><init>(Ljava/lang/String;Lf9/l0;)V

    return-object v0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "PluginHoneyBoardDataListManager"

    return-object p0
.end method
