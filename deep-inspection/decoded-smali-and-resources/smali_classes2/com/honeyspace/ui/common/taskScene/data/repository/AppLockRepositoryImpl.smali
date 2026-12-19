.class public final Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/ui/common/taskScene/domain/repository/AppLockRepository;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$AppLockRepositoryModule;,
        Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field private static final APP_LOCK_TEXT_WEIGHT:I = 0x258

.field public static final Companion:Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$Companion;


# instance fields
.field private appLockBitmap:Landroid/graphics/Bitmap;

.field private final applicationScope:Lkotlinx/coroutines/CoroutineScope;

.field private final context:Landroid/content/Context;

.field private hasConfigurationChanged:Z

.field private final lockManager:Lcom/samsung/android/app/SemAppLockManager;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->Companion:Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 6
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->context:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->applicationScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/samsung/android/app/SemAppLockManager;

    invoke-direct {v0, p1}, Lcom/samsung/android/app/SemAppLockManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->lockManager:Lcom/samsung/android/app/SemAppLockManager;

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->createAppLockBitmap()Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->appLockBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$1;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl$1;-><init>(Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    move-object v0, p2

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public static final synthetic access$getContext$p(Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->context:Landroid/content/Context;

    return-object p0
.end method

.method public static final synthetic access$setHasConfigurationChanged$p(Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->hasConfigurationChanged:Z

    return-void
.end method

.method private final createAppLockBitmap()Landroid/graphics/Bitmap;
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->task_scene_app_lock_bound_size:I

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v2, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-direct {p0, v2, v0}, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->drawAppLockIcon(Landroid/graphics/Canvas;Landroid/content/res/Resources;)V

    invoke-direct {p0, v2, v0}, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->drawAppLockText(Landroid/graphics/Canvas;Landroid/content/res/Resources;)V

    const-string p0, "createBitmap(\n          \u2026)\n            }\n        }"

    invoke-static {v1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v1
.end method

.method private final drawAppLockIcon(Landroid/graphics/Canvas;Landroid/content/res/Resources;)V
    .locals 3

    sget p0, Lcom/honeyspace/ui/common/R$drawable;->recents_app_lock_icon:I

    const/4 v0, 0x0

    invoke-virtual {p2, p0, v0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    float-to-int v0, v0

    sget v1, Lcom/honeyspace/ui/common/R$dimen;->task_scene_app_lock_bound_padding:I

    invoke-virtual {p2, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v2

    add-int/2addr v2, p2

    invoke-virtual {p0, v0, p2, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    invoke-virtual {p0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private final drawAppLockText(Landroid/graphics/Canvas;Landroid/content/res/Resources;)V
    .locals 3

    new-instance p0, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroid/graphics/Paint;-><init>(I)V

    sget v0, Lcom/honeyspace/ui/common/R$color;->task_scene_app_lock_text_color:I

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget v0, Lcom/honeyspace/ui/common/R$dimen;->task_scene_app_lock_text_size:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Landroid/graphics/Paint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    const/16 v1, 0x258

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/graphics/Typeface;->create(Landroid/graphics/Typeface;IZ)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget v0, Lcom/honeyspace/ui/common/R$string;->task_scene_app_lock:I

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, p2, v2, v1, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    sub-int/2addr v2, v0

    int-to-float v0, v2

    invoke-virtual {p1, p2, v1, v0, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method public getAppLockBitmap()Landroid/graphics/Bitmap;
    .locals 1

    iget-boolean v0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->hasConfigurationChanged:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->hasConfigurationChanged:Z

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->createAppLockBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->appLockBitmap:Landroid/graphics/Bitmap;

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->appLockBitmap:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public getAppLockEnabled()Z
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->lockManager:Lcom/samsung/android/app/SemAppLockManager;

    invoke-virtual {p0}, Lcom/samsung/android/app/SemAppLockManager;->isAppLockEnabled()Z

    move-result p0

    return p0
.end method

.method public isAppLocked(Lcom/android/systemui/shared/recents/model/Task;)Z
    .locals 1

    const-string v0, "task"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p1, p1, Lcom/android/systemui/shared/recents/model/Task;->key:Lcom/android/systemui/shared/recents/model/Task$TaskKey;

    invoke-virtual {p1}, Lcom/android/systemui/shared/recents/model/Task$TaskKey;->getComponent()Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->lockManager:Lcom/samsung/android/app/SemAppLockManager;

    invoke-virtual {p0, p1}, Lcom/samsung/android/app/SemAppLockManager;->isPackageLocked(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method public setAppLockBitmap(Landroid/graphics/Bitmap;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/taskScene/data/repository/AppLockRepositoryImpl;->appLockBitmap:Landroid/graphics/Bitmap;

    return-void
.end method
