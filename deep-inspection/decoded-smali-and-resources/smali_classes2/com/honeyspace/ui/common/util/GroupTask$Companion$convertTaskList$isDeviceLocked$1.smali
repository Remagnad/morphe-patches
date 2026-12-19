.class final Lcom/honeyspace/ui/common/util/GroupTask$Companion$convertTaskList$isDeviceLocked$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/util/GroupTask$Companion;->convertTaskList(Ljava/util/List;Landroid/content/Context;)Ljava/util/List;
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


# instance fields
.field final synthetic $keyguardManagerCompat:Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;

.field final synthetic $lockedMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/Map;Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Boolean;",
            ">;",
            "Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/honeyspace/ui/common/util/GroupTask$Companion$convertTaskList$isDeviceLocked$1;->$lockedMap:Ljava/util/Map;

    iput-object p2, p0, Lcom/honeyspace/ui/common/util/GroupTask$Companion$convertTaskList$isDeviceLocked$1;->$keyguardManagerCompat:Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(I)Ljava/lang/Boolean;
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/util/GroupTask$Companion$convertTaskList$isDeviceLocked$1;->$lockedMap:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget-object p0, p0, Lcom/honeyspace/ui/common/util/GroupTask$Companion$convertTaskList$isDeviceLocked$1;->$keyguardManagerCompat:Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;

    .line 3
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_0

    .line 4
    invoke-virtual {p0, p1}, Lcom/android/systemui/shared/launcher/KeyguardManagerCompat;->isDeviceLocked(I)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 5
    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 6
    :cond_0
    check-cast v2, Ljava/lang/Boolean;

    return-object v2
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/util/GroupTask$Companion$convertTaskList$isDeviceLocked$1;->invoke(I)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0
.end method
