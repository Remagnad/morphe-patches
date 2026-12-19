.class public final Li5/b;
.super Lw0/h;
.source "SourceFile"


# instance fields
.field public final synthetic i:I


# direct methods
.method public constructor <init>(I)V
    .locals 1

    iput p1, p0, Li5/b;->i:I

    const/4 v0, 0x1

    if-eq p1, v0, :cond_0

    invoke-direct {p0}, Lw0/h;-><init>()V

    iget-object p0, p0, Lw0/h;->h:Ljava/lang/Object;

    check-cast p0, Li5/c;

    iput-boolean v0, p0, Li5/c;->p:Z

    return-void

    :cond_0
    invoke-direct {p0}, Lw0/h;-><init>()V

    iget-object p0, p0, Lw0/h;->h:Ljava/lang/Object;

    check-cast p0, Li5/c;

    const/4 p1, 0x0

    iput-boolean p1, p0, Li5/c;->p:Z

    return-void
.end method


# virtual methods
.method public final b(Landroid/content/res/TypedArray;)Lw0/h;
    .locals 5

    iget v0, p0, Li5/b;->i:I

    packed-switch v0, :pswitch_data_0

    invoke-super {p0, p1}, Lw0/h;->b(Landroid/content/res/TypedArray;)Lw0/h;

    move-result-object p0

    return-object p0

    :pswitch_0
    invoke-super {p0, p1}, Lw0/h;->b(Landroid/content/res/TypedArray;)Lw0/h;

    const/4 v0, 0x2

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    iget-object v2, p0, Lw0/h;->h:Ljava/lang/Object;

    if-eqz v1, :cond_0

    move-object v1, v2

    check-cast v1, Li5/c;

    iget v3, v1, Li5/c;->e:I

    invoke-virtual {p1, v0, v3}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v0

    iget v3, v1, Li5/c;->e:I

    const/high16 v4, -0x1000000

    and-int/2addr v3, v4

    const v4, 0xffffff

    and-int/2addr v0, v4

    or-int/2addr v0, v3

    iput v0, v1, Li5/c;->e:I

    :cond_0
    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v1

    if-eqz v1, :cond_1

    check-cast v2, Li5/c;

    iget v1, v2, Li5/c;->d:I

    invoke-virtual {p1, v0, v1}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result p1

    iput p1, v2, Li5/c;->d:I

    :cond_1
    return-object p0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method
