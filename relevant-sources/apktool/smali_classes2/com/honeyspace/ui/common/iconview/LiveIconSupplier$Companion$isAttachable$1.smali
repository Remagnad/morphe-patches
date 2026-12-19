.class final Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;->INSTANCE:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;
    .locals 1

    const-string p0, "component"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string v0, "com.sec.android.app.clockpackage"

    invoke-static {p0, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 3
    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const-string p1, "com.samsung.android.calendar"

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Companion$isAttachable$1;->invoke(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
