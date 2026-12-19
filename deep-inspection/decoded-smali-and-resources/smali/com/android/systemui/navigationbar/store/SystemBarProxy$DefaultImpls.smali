.class public final Lcom/android/systemui/navigationbar/store/SystemBarProxy$DefaultImpls;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/systemui/navigationbar/store/SystemBarProxy;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static addCallback(Lcom/android/systemui/navigationbar/store/SystemBarProxy;Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/navigationbar/store/SystemBarProxy;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string p0, "action"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static dump(Lcom/android/systemui/navigationbar/store/SystemBarProxy;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 0

    const-string p0, "fd"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "pw"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "args"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method

.method public static getNavigationBarMode(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)I
    .locals 0

    sget-object p0, Lcom/android/systemui/navigationbar/store/SystemBarProxy;->Companion:Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;

    invoke-virtual {p0}, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->getMode3Button()I

    move-result p0

    return p0
.end method

.method public static isGesturalMode(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static isOpaqueNavigationBar(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static isRotationLocked(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static isSupportPhoneLayoutProvider(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)Z
    .locals 0

    const/4 p0, 0x1

    return p0
.end method

.method public static isTablet(Lcom/android/systemui/navigationbar/store/SystemBarProxy;)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static metricsAction(Lcom/android/systemui/navigationbar/store/SystemBarProxy;I)V
    .locals 0

    return-void
.end method

.method public static metricsVisible(Lcom/android/systemui/navigationbar/store/SystemBarProxy;I)V
    .locals 0

    return-void
.end method

.method public static removeCallback(Lcom/android/systemui/navigationbar/store/SystemBarProxy;Ljava/util/function/Consumer;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/systemui/navigationbar/store/SystemBarProxy;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    const-string p0, "action"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    return-void
.end method
