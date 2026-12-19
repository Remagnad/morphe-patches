.class public final Lgf/a;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lgf/a;->e:I

    iput-object p2, p0, Lgf/a;->h:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 2

    iget v0, p0, Lgf/a;->e:I

    const-class v1, Lcom/honeyspace/common/di/SingletonEntryPoint;

    iget-object p0, p0, Lgf/a;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 3
    :pswitch_0
    check-cast p0, Llf/s;

    .line 4
    iget-object v0, p0, Llf/s;->e:Landroid/content/Context;

    .line 5
    invoke-static {v0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 6
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    .line 7
    iget-object p0, p0, Llf/s;->e:Landroid/content/Context;

    .line 8
    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 9
    :goto_0
    check-cast p0, Lcom/sec/android/app/launcher/LauncherApplication;

    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v1}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 10
    invoke-interface {v0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getHoneySpaceUtility()Lcom/honeyspace/common/utils/HoneySpaceUtility;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/honeyspace/common/utils/HoneySpaceUtility;->getWindowBound(Landroid/content/Context;)Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x4
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Integer;
    .locals 1

    iget v0, p0, Lgf/a;->e:I

    iget-object p0, p0, Lgf/a;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    check-cast p0, Llf/b;

    invoke-virtual {p0}, Llf/b;->d()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 2
    :goto_0
    check-cast p0, Llf/i0;

    invoke-virtual {p0}, Llf/i0;->getItem()Lcom/honeyspace/sdk/source/entity/BaseItem;

    move-result-object p0

    invoke-interface {p0}, Lcom/honeyspace/sdk/source/entity/BaseItem;->getId()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x3
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 12

    const-string v0, "OCRDataProvider is not found"

    const-string v1, "com.samsung.android.sdk.ocr"

    const-string v2, "OCRDataProvider Version = "

    sget-object v3, Lmm/n;->a:Lmm/n;

    iget v4, p0, Lgf/a;->e:I

    const/4 v5, 0x1

    const/4 v6, 0x0

    const-class v7, Lcom/honeyspace/common/di/SingletonEntryPoint;

    const/4 v8, 0x0

    iget-object v9, p0, Lgf/a;->h:Ljava/lang/Object;

    packed-switch v4, :pswitch_data_0

    goto/16 :goto_11

    :pswitch_0
    return-object v9

    :pswitch_1
    packed-switch v4, :pswitch_data_1

    goto :goto_0

    .line 17
    :pswitch_2
    check-cast v9, [Ljava/lang/Object;

    invoke-static {v9}, Lzn/a;->O([Ljava/lang/Object;)Lx0/f;

    move-result-object p0

    goto :goto_1

    .line 18
    :goto_0
    check-cast v9, Ljava/lang/Iterable;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    return-object p0

    :pswitch_3
    packed-switch v4, :pswitch_data_2

    goto :goto_2

    .line 19
    :pswitch_4
    check-cast v9, [Ljava/lang/Object;

    invoke-static {v9}, Lzn/a;->O([Ljava/lang/Object;)Lx0/f;

    move-result-object p0

    goto :goto_3

    .line 20
    :goto_2
    check-cast v9, Ljava/lang/Iterable;

    invoke-interface {v9}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    return-object p0

    .line 21
    :pswitch_5
    check-cast v9, Lvl/c;

    invoke-virtual {v9}, Landroid/content/Context;->getDisplay()Landroid/view/Display;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/view/Display;->getDisplayId()I

    move-result p0

    .line 22
    iget-object v0, v9, Lvl/c;->e:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    .line 23
    invoke-interface {v0, p0}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;->generatedComponent(I)Ljava/lang/Object;

    move-result-object p0

    move-object v8, p0

    check-cast v8, Lcom/honeyspace/common/di/HoneySpaceComponent;

    .line 24
    :cond_0
    const-class p0, Ly8/d;

    .line 25
    invoke-static {v8, p0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ly8/d;

    .line 26
    check-cast p0, Lgl/q;

    invoke-virtual {p0}, Lgl/q;->getHoneyFactory()Lcom/honeyspace/sdk/HoneyFactory;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_6
    invoke-static {v8, v5, v8}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object p0

    check-cast v9, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;

    .line 28
    iget-object v0, v9, Lcom/sec/android/app/launcher/overlayapps/OverlayAppsService;->dispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz v0, :cond_1

    .line 29
    invoke-interface {p0, v0}, Lkotlin/coroutines/CoroutineContext;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object p0

    invoke-static {p0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "dispatcher"

    .line 30
    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v8

    .line 31
    :pswitch_7
    check-cast v9, Lcom/sec/android/app/launcher/gts/HoneySpaceGtsCellProvider;

    invoke-virtual {v9}, Landroid/content/ContentProvider;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-class v0, Lml/p;

    .line 32
    invoke-static {p0, v0}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lml/p;

    .line 33
    check-cast p0, Lgl/t;

    .line 34
    iget-object p0, p0, Lgl/t;->d1:Ljavax/inject/Provider;

    .line 35
    invoke-interface {p0}, Ljavax/inject/Provider;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lml/o;

    return-object p0

    .line 36
    :pswitch_8
    invoke-virtual {p0}, Lgf/a;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 37
    :pswitch_9
    check-cast v9, Loj/k;

    .line 38
    iget-object p0, v9, Loj/k;->e:Landroid/content/Context;

    .line 39
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v7}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 40
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getOpenThemeDataSource()Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    move-result-object p0

    return-object p0

    .line 41
    :pswitch_a
    check-cast v9, Lhj/a;

    .line 42
    iget p0, v9, Lhj/a;->h:I

    .line 43
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p0, p0, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p0

    const-string v0, "createBitmap(iconSize, i\u2026 Bitmap.Config.ARGB_8888)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    .line 44
    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0, p0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 45
    iget-object v1, v9, Lhj/a;->e:Landroid/content/Context;

    iget-boolean v2, v9, Lhj/a;->i:Z

    const v3, 0x7f0600db

    if-eqz v2, :cond_2

    .line 46
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f0800e7

    invoke-virtual {v2, v4, v8}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 47
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    .line 48
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v3, v8}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v3

    .line 49
    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    .line 50
    invoke-direct {v4, v3, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_4

    .line 51
    :cond_2
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v4, 0x7f0800ea

    invoke-virtual {v2, v4, v8}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 52
    new-instance v4, Landroid/graphics/PorterDuffColorFilter;

    .line 53
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5, v3, v8}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v3

    .line 54
    sget-object v5, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    .line 55
    invoke-direct {v4, v3, v5}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 56
    :goto_4
    iget v3, v9, Lhj/a;->h:I

    .line 57
    invoke-virtual {v2, v6, v6, v3, v3}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 58
    invoke-virtual {v2, v0}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 59
    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {v0, v1, p0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    .line 60
    :pswitch_b
    invoke-virtual {p0}, Lgf/a;->invoke()V

    return-object v3

    .line 61
    :pswitch_c
    check-cast v9, Lci/b;

    const p0, 0x7f0a03b3

    invoke-virtual {v9, p0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/ImageView;

    .line 62
    iget-object v0, v9, Lci/b;->h:Landroid/graphics/drawable/Drawable;

    .line 63
    invoke-virtual {p0, v0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    return-object p0

    .line 64
    :pswitch_d
    new-instance p0, Lqh/a;

    check-cast v9, Lyf/a;

    .line 65
    iget-object v3, v9, Lyf/a;->a:Landroid/content/Context;

    const-string v4, "this.applicationContext"

    .line 66
    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, v3}, Lqh/a;-><init>(Ljava/lang/Object;)V

    const-string v4, "Recognizer"

    .line 67
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v7

    const/16 v9, 0x80

    .line 68
    :try_start_0
    invoke-virtual {v7, v1, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v7

    .line 69
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v11, v7, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, ", Version Code = "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v11, v7, Landroid/content/pm/PackageInfo;->versionCode:I

    invoke-static {v11}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v4, v10}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 70
    iget v4, v7, Landroid/content/pm/PackageInfo;->versionCode:I
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const v7, 0x68e7780

    if-lt v4, v7, :cond_3

    move v4, v6

    goto :goto_6

    :catch_0
    move-exception v7

    .line 71
    invoke-virtual {v7}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v7

    invoke-static {v4, v7}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_5

    .line 72
    :catch_1
    invoke-static {v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3
    :goto_5
    move v4, v5

    :goto_6
    if-eqz v4, :cond_7

    .line 73
    invoke-static {}, Lxh/a;->a()Z

    move-result v4

    if-eqz v4, :cond_6

    .line 74
    sget-boolean v4, Lcom/samsung/android/sdk/pen/ocr/SpenOcrEngine;->a:Z

    const-string v7, "SpenOcrEngine"

    if-nez v4, :cond_4

    const-string v0, "SOCR is not supported: so library does not exist."

    .line 75
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_7
    move v0, v6

    goto :goto_a

    .line 76
    :cond_4
    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    .line 77
    :try_start_1
    invoke-virtual {v3, v1, v9}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 78
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v7, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2

    move v0, v5

    goto :goto_9

    :catch_2
    move-exception v0

    .line 79
    invoke-virtual {v0}, Ljava/lang/Throwable;->getLocalizedMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 80
    :catch_3
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_8
    move v0, v6

    :goto_9
    if-nez v0, :cond_5

    const-string v0, "SOCR is not supported: OCR provider does not exist."

    .line 81
    invoke-static {v7, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_7

    :cond_5
    move v0, v5

    :goto_a
    if-eqz v0, :cond_6

    goto :goto_b

    :cond_6
    move v5, v6

    goto :goto_b

    .line 82
    :cond_7
    invoke-static {}, Lxh/a;->a()Z

    move-result v5

    :goto_b
    const-string v0, "isSupported "

    .line 83
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1, v0}, Lgi/k;->U(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "VisionTextImpl"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v5, :cond_8

    move-object v8, p0

    :cond_8
    return-object v8

    .line 84
    :pswitch_e
    check-cast v9, Ltf/d;

    .line 85
    iget-object p0, v9, Ltf/d;->e:Landroid/content/Context;

    .line 86
    invoke-static {p0}, Lcom/honeyspace/common/utils/ContextExtensionKt;->getHomeAppContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    invoke-static {p0, v7}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/di/SingletonEntryPoint;

    .line 87
    invoke-interface {p0}, Lcom/honeyspace/common/di/SingletonEntryPoint;->getSALoggingHelper()Lcom/honeyspace/common/log/SALogging;

    move-result-object p0

    return-object p0

    .line 88
    :pswitch_f
    check-cast v9, Lqf/d;

    .line 89
    iget-object p0, v9, Lqf/d;->i:Landroid/view/View;

    if-eqz p0, :cond_9

    .line 90
    invoke-static {p0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->removeFromParent(Landroid/view/View;)V

    goto :goto_c

    :cond_9
    move-object v3, v8

    :goto_c
    return-object v3

    .line 91
    :pswitch_10
    check-cast v9, Lkf/m;

    iget-object p0, v9, Lkf/m;->j:Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;->getAllWidgetInfo()Ljava/util/HashMap;

    move-result-object p0

    return-object p0

    .line 92
    :pswitch_11
    check-cast v9, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceCellLayoutContainer;

    invoke-virtual {v9}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.presentation.WorkspaceFastRecyclerView"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/presentation/WorkspaceFastRecyclerView;

    return-object p0

    .line 93
    :pswitch_12
    invoke-virtual {p0}, Lgf/a;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 94
    :pswitch_13
    invoke-virtual {p0}, Lgf/a;->invoke()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    return-object p0

    .line 95
    :pswitch_14
    invoke-virtual {p0}, Lgf/a;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 96
    :pswitch_15
    invoke-virtual {p0}, Lgf/a;->invoke()V

    return-object v3

    :pswitch_16
    packed-switch v4, :pswitch_data_3

    goto :goto_d

    .line 97
    :pswitch_17
    check-cast v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;

    .line 98
    iget-object p0, v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;->e:Landroid/view/ViewGroup;

    goto :goto_e

    .line 99
    :goto_d
    check-cast v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ExpandedWidgetViewTablet;

    .line 100
    iget-object p0, v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ExpandedWidgetViewTablet;->e:Landroid/view/ViewGroup;

    :goto_e
    return-object p0

    :pswitch_18
    packed-switch v4, :pswitch_data_4

    goto :goto_f

    .line 101
    :pswitch_19
    check-cast v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;

    .line 102
    iget-object p0, v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/AddWidgetView;->e:Landroid/view/ViewGroup;

    goto :goto_10

    .line 103
    :goto_f
    check-cast v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ExpandedWidgetViewTablet;

    .line 104
    iget-object p0, v9, Lcom/honeyspace/ui/honeypots/widgetlist/presentation/ExpandedWidgetViewTablet;->e:Landroid/view/ViewGroup;

    :goto_10
    return-object p0

    .line 105
    :goto_11
    check-cast v9, Lhn/h;

    .line 106
    iget-object p0, v9, Lhn/h;->f:[Lhn/g;

    .line 107
    invoke-static {v9, p0}, Lt5/f;->u(Lhn/g;[Lhn/g;)I

    move-result p0

    .line 108
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_18
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_3
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x13
        :pswitch_2
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x13
        :pswitch_4
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x0
        :pswitch_17
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x0
        :pswitch_19
    .end packed-switch
.end method

.method public final invoke()V
    .locals 3

    iget v0, p0, Lgf/a;->e:I

    iget-object p0, p0, Lgf/a;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 11
    :pswitch_0
    check-cast p0, Ljava/util/ArrayList;

    .line 12
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/honeyspace/ui/common/widget/WidgetListData;

    .line 13
    invoke-virtual {v0}, Lcom/honeyspace/ui/common/widget/WidgetListData;->getWidgetData()Ljava/util/ArrayList;

    move-result-object v0

    .line 14
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/honeyspace/ui/common/widget/WidgetData;

    const/4 v2, 0x0

    .line 15
    invoke-virtual {v1, v2}, Lcom/honeyspace/ui/common/widget/BaseData;->setDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_1
    return-void

    .line 16
    :goto_1
    check-cast p0, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/appsedge/ui/folder/viewmodel/AppsEdgeFolderViewModel;->x0()V

    return-void

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method
