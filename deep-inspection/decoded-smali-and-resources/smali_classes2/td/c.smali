.class public final Ltd/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/navigationbar/store/SystemBarProxy;
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field public static volatile i:Ltd/c;


# instance fields
.field public e:Z

.field public final h:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltd/c;->h:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final addCallback(Ljava/util/function/Consumer;)V
    .locals 1

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object p0, p0, Ltd/c;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public final dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/android/systemui/navigationbar/store/SystemBarProxy$DefaultImpls;->dump(Lcom/android/systemui/navigationbar/store/SystemBarProxy;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    return-void
.end method

.method public final getNavigationBarMode()I
    .locals 0

    invoke-static {p0}, Lcom/android/systemui/navigationbar/store/SystemBarProxy$DefaultImpls;->getNavigationBarMode(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)I

    move-result p0

    return p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "TaskbarProxy"

    return-object p0
.end method

.method public final isGesturalMode()Z
    .locals 2

    const/4 p0, 0x0

    const-string v0, "navigation_bar_gesture_while_hidden"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    move v1, v0

    :cond_0
    return v1
.end method

.method public final isOpaqueNavigationBar()Z
    .locals 0

    invoke-static {p0}, Lcom/android/systemui/navigationbar/store/SystemBarProxy$DefaultImpls;->isOpaqueNavigationBar(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)Z

    move-result p0

    return p0
.end method

.method public final isRotationLocked()Z
    .locals 0

    iget-boolean p0, p0, Ltd/c;->e:Z

    return p0
.end method

.method public final isSupportPhoneLayoutProvider()Z
    .locals 0

    invoke-static {p0}, Lcom/android/systemui/navigationbar/store/SystemBarProxy$DefaultImpls;->isSupportPhoneLayoutProvider(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)Z

    move-result p0

    return p0
.end method

.method public final isTablet()Z
    .locals 1

    sget-object p0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/samsung/android/view/SemWindowManager;->getInstance()Lcom/samsung/android/view/SemWindowManager;

    move-result-object v0

    invoke-virtual {v0}, Lcom/samsung/android/view/SemWindowManager;->isFolded()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public final metricsAction(I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/android/systemui/navigationbar/store/SystemBarProxy$DefaultImpls;->metricsAction(Lcom/android/systemui/navigationbar/store/SystemBarProxy;I)V

    return-void
.end method

.method public final metricsVisible(I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/android/systemui/navigationbar/store/SystemBarProxy$DefaultImpls;->metricsVisible(Lcom/android/systemui/navigationbar/store/SystemBarProxy;I)V

    return-void
.end method

.method public final removeCallback(Ljava/util/function/Consumer;)V
    .locals 1

    const-string v0, "action"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    :try_start_0
    iget-object p0, p0, Ltd/c;->h:Ljava/util/ArrayList;

    invoke-virtual {p0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method
