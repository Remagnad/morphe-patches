.class public final Lp3/i;
.super Landroid/view/animation/Animation;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:I

.field public final synthetic i:Lp3/n;


# direct methods
.method public constructor <init>(Lp3/n;I)V
    .locals 0

    iput-object p1, p0, Lp3/i;->i:Lp3/n;

    iput p2, p0, Lp3/i;->e:I

    const/16 p1, 0xff

    iput p1, p0, Lp3/i;->h:I

    invoke-direct {p0}, Landroid/view/animation/Animation;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyTransformation(FLandroid/view/animation/Transformation;)V
    .locals 2

    iget-object p2, p0, Lp3/i;->i:Lp3/n;

    iget-object p2, p2, Lp3/n;->I:Lp3/f;

    iget v0, p0, Lp3/i;->e:I

    int-to-float v1, v0

    iget p0, p0, Lp3/i;->h:I

    sub-int/2addr p0, v0

    int-to-float p0, p0

    mul-float/2addr p0, p1

    add-float/2addr p0, v1

    float-to-int p0, p0

    invoke-virtual {p2, p0}, Lp3/f;->setAlpha(I)V

    return-void
.end method
