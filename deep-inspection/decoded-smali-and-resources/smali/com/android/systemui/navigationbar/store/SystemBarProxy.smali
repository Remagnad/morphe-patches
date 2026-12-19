.class public interface abstract Lcom/android/systemui/navigationbar/store/SystemBarProxy;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;,
        Lcom/android/systemui/navigationbar/store/SystemBarProxy$DefaultImpls;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;->$$INSTANCE:Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;

    sput-object v0, Lcom/android/systemui/navigationbar/store/SystemBarProxy;->Companion:Lcom/android/systemui/navigationbar/store/SystemBarProxy$Companion;

    return-void
.end method


# virtual methods
.method public abstract addCallback(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
.end method

.method public abstract getNavigationBarMode()I
.end method

.method public abstract isGesturalMode()Z
.end method

.method public abstract isOpaqueNavigationBar()Z
.end method

.method public abstract isRotationLocked()Z
.end method

.method public abstract isSupportPhoneLayoutProvider()Z
.end method

.method public abstract isTablet()Z
.end method

.method public abstract metricsAction(I)V
.end method

.method public abstract metricsVisible(I)V
.end method

.method public abstract removeCallback(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation
.end method
