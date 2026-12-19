.class public final Lcom/honeyspace/transition/utils/ObjectWrapper$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/transition/utils/ObjectWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/transition/utils/ObjectWrapper$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final unwrap(Landroid/os/IBinder;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Landroid/os/IBinder;",
            ")TT;"
        }
    .end annotation

    instance-of p0, p1, Lcom/honeyspace/transition/utils/ObjectWrapper;

    if-eqz p0, :cond_0

    check-cast p1, Lcom/honeyspace/transition/utils/ObjectWrapper;

    invoke-virtual {p1}, Lcom/honeyspace/transition/utils/ObjectWrapper;->get()Ljava/lang/Object;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method

.method public final wrap(Ljava/lang/Object;)Landroid/os/IBinder;
    .locals 0

    const-string p0, "obj"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/transition/utils/ObjectWrapper;

    invoke-direct {p0, p1}, Lcom/honeyspace/transition/utils/ObjectWrapper;-><init>(Ljava/lang/Object;)V

    return-object p0
.end method
