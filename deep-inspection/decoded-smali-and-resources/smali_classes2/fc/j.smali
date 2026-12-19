.class public final Lfc/j;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lfc/l;

.field public final synthetic i:Lcom/honeyspace/common/ui/window/WindowBounds;


# direct methods
.method public constructor <init>(Lcom/honeyspace/common/ui/window/WindowBounds;Lfc/l;)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Lfc/j;->e:I

    .line 1
    iput-object p1, p0, Lfc/j;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    iput-object p2, p0, Lfc/j;->h:Lfc/l;

    invoke-direct {p0, v0}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method

.method public constructor <init>(Lfc/l;Lcom/honeyspace/common/ui/window/WindowBounds;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Lfc/j;->e:I

    .line 2
    iput-object p1, p0, Lfc/j;->h:Lfc/l;

    iput-object p2, p0, Lfc/j;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Integer;
    .locals 2

    iget v0, p0, Lfc/j;->e:I

    iget-object v1, p0, Lfc/j;->h:Lfc/l;

    iget-object p0, p0, Lfc/j;->i:Lcom/honeyspace/common/ui/window/WindowBounds;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getHeight()I

    move-result p0

    .line 2
    iget-object v0, v1, Lfc/l;->f:Lmm/j;

    .line 3
    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    sub-int/2addr p0, v0

    .line 4
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 5
    :goto_0
    invoke-virtual {v1}, Lfc/l;->h()I

    move-result v0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->getInsets()Landroid/graphics/Insets;

    move-result-object p0

    iget p0, p0, Landroid/graphics/Insets;->bottom:I

    add-int/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lfc/j;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 6
    :pswitch_0
    invoke-virtual {p0}, Lfc/j;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 7
    :goto_0
    invoke-virtual {p0}, Lfc/j;->invoke()Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
