.class public final Lse/s;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lse/w;


# direct methods
.method public synthetic constructor <init>(Lse/w;I)V
    .locals 0

    iput p2, p0, Lse/s;->e:I

    iput-object p1, p0, Lse/s;->h:Lse/w;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/graphics/PointF;
    .locals 2

    iget v0, p0, Lse/s;->e:I

    iget-object p0, p0, Lse/s;->h:Lse/w;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 17
    :pswitch_0
    new-instance v0, Landroid/graphics/PointF;

    .line 18
    iget-object v1, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 19
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getLaunchScale()Lmm/f;

    move-result-object v1

    .line 20
    iget-object v1, v1, Lmm/f;->e:Ljava/lang/Object;

    .line 21
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 22
    iget-object p0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 23
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getLaunchScale()Lmm/f;

    move-result-object p0

    .line 24
    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    .line 25
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0

    .line 26
    :goto_0
    new-instance v0, Landroid/graphics/PointF;

    .line 27
    iget-object v1, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 28
    invoke-virtual {v1}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getLaunchScale()Lmm/f;

    move-result-object v1

    .line 29
    iget-object v1, v1, Lmm/f;->e:Ljava/lang/Object;

    .line 30
    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->floatValue()F

    move-result v1

    .line 31
    iget-object p0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 32
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getLaunchScale()Lmm/f;

    move-result-object p0

    .line 33
    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    .line 34
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    invoke-direct {v0, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Float;
    .locals 1

    iget v0, p0, Lse/s;->e:I

    iget-object p0, p0, Lse/s;->h:Lse/w;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget-object v0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 2
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getLaunchScale()Lmm/f;

    move-result-object v0

    .line 3
    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    .line 4
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 5
    iget-object p0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 6
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getLaunchScale()Lmm/f;

    move-result-object p0

    .line 7
    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    .line 8
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    div-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 9
    :goto_0
    iget-object v0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 10
    invoke-virtual {v0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getLaunchScale()Lmm/f;

    move-result-object v0

    .line 11
    iget-object v0, v0, Lmm/f;->e:Ljava/lang/Object;

    .line 12
    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->floatValue()F

    move-result v0

    .line 13
    iget-object p0, p0, Lse/w;->w:Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;

    .line 14
    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/tasklist/presentation/TaskView;->getLaunchScale()Lmm/f;

    move-result-object p0

    .line 15
    iget-object p0, p0, Lmm/f;->h:Ljava/lang/Object;

    .line 16
    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->floatValue()F

    move-result p0

    div-float/2addr v0, p0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lse/s;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 35
    :pswitch_0
    invoke-virtual {p0}, Lse/s;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 36
    :pswitch_1
    invoke-virtual {p0}, Lse/s;->invoke()Landroid/graphics/PointF;

    move-result-object p0

    return-object p0

    .line 37
    :pswitch_2
    invoke-virtual {p0}, Lse/s;->invoke()Ljava/lang/Float;

    move-result-object p0

    return-object p0

    .line 38
    :goto_0
    invoke-virtual {p0}, Lse/s;->invoke()Landroid/graphics/PointF;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
