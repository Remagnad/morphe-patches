.class public final Lw3/f;
.super Lw3/i;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    iput p1, p0, Lw3/f;->a:I

    iput-object p2, p0, Lw3/f;->b:Ljava/lang/Object;

    invoke-direct {p0}, Lw3/i;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 1

    iget v0, p0, Lw3/f;->a:I

    iget-object p0, p0, Lw3/f;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/viewpager2/widget/ViewPager2;

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/viewpager2/widget/ViewPager2;->k:Z

    iget-object p0, p0, Landroidx/viewpager2/widget/ViewPager2;->r:Lw3/e;

    iput-boolean v0, p0, Lw3/e;->l:Z

    return-void

    :goto_0
    check-cast p0, Lw3/l;

    invoke-virtual {p0}, Lw3/l;->w()V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
