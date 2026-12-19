.class public final Landroidx/appcompat/widget/q0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public h:I

.field public i:Landroid/view/View;

.field public j:Ljava/lang/Object;

.field public final synthetic k:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/v0;Landroid/widget/TextView;Landroid/graphics/Typeface;I)V
    .locals 1

    const/4 v0, 0x0

    iput v0, p0, Landroidx/appcompat/widget/q0;->e:I

    .line 4
    iput-object p1, p0, Landroidx/appcompat/widget/q0;->k:Ljava/lang/Object;

    iput-object p2, p0, Landroidx/appcompat/widget/q0;->i:Landroid/view/View;

    iput-object p3, p0, Landroidx/appcompat/widget/q0;->j:Ljava/lang/Object;

    iput p4, p0, Landroidx/appcompat/widget/q0;->h:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Lu9/h;)V
    .locals 1

    const/4 v0, 0x1

    iput v0, p0, Landroidx/appcompat/widget/q0;->e:I

    .line 1
    iput-object p1, p0, Landroidx/appcompat/widget/q0;->k:Ljava/lang/Object;

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, -0x1

    .line 3
    iput p1, p0, Landroidx/appcompat/widget/q0;->h:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    iget v0, p0, Landroidx/appcompat/widget/q0;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Landroidx/appcompat/widget/q0;->i:Landroid/view/View;

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Landroidx/appcompat/widget/q0;->j:Ljava/lang/Object;

    check-cast v1, Landroid/graphics/Typeface;

    iget p0, p0, Landroidx/appcompat/widget/q0;->h:I

    invoke-virtual {v0, v1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    return-void

    :goto_0
    iget-object v0, p0, Landroidx/appcompat/widget/q0;->i:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    goto :goto_1

    :cond_0
    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Landroidx/appcompat/widget/q0;->h:I

    instance-of v2, v0, Ljava/lang/Integer;

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    move-object v2, v0

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    if-ne v1, v2, :cond_2

    iget-object v0, p0, Landroidx/appcompat/widget/q0;->i:Landroid/view/View;

    check-cast v0, Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    iget-object p0, p0, Landroidx/appcompat/widget/q0;->j:Ljava/lang/Object;

    check-cast p0, Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    :cond_2
    :goto_2
    iget-object v1, p0, Landroidx/appcompat/widget/q0;->k:Ljava/lang/Object;

    check-cast v1, Lu9/h;

    iget v2, p0, Landroidx/appcompat/widget/q0;->h:I

    iget-object v3, p0, Landroidx/appcompat/widget/q0;->j:Ljava/lang/Object;

    check-cast v3, Landroid/graphics/drawable/Drawable;

    iget-object p0, p0, Landroidx/appcompat/widget/q0;->i:Landroid/view/View;

    check-cast p0, Landroid/widget/ImageView;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "setImageDrawable: collect "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->warn(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_3
    :goto_3
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
