.class public final synthetic Landroidx/picker/widget/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx0/h;


# instance fields
.field public final synthetic e:Landroidx/picker/widget/u;

.field public final synthetic h:J


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/SeslAppPickerGridView;J)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/picker/widget/r;->e:Landroidx/picker/widget/u;

    iput-wide p2, p0, Landroidx/picker/widget/r;->h:J

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 3

    iget-object v0, p0, Landroidx/picker/widget/r;->e:Landroidx/picker/widget/u;

    iget-wide v1, p0, Landroidx/picker/widget/r;->h:J

    invoke-virtual {v0, v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->findViewHolderForItemId(J)Landroidx/recyclerview/widget/t2;

    move-result-object p0

    instance-of v0, p0, Lv1/l;

    if-eqz v0, :cond_0

    check-cast p0, Lv1/l;

    invoke-interface {p0}, Lv1/l;->i()Lkotlinx/coroutines/DisposableHandle;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return-object p0
.end method
