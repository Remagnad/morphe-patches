.class public final La7/n;
.super Landroid/animation/AnimatorListenerAdapter;
.source "SourceFile"


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroid/widget/TextView;

.field public final synthetic i:I

.field public final synthetic j:Landroid/widget/TextView;

.field public final synthetic k:La7/o;


# direct methods
.method public constructor <init>(La7/o;ILandroid/widget/TextView;ILandroid/widget/TextView;)V
    .locals 0

    iput-object p1, p0, La7/n;->k:La7/o;

    iput p2, p0, La7/n;->e:I

    iput-object p3, p0, La7/n;->h:Landroid/widget/TextView;

    iput p4, p0, La7/n;->i:I

    iput-object p5, p0, La7/n;->j:Landroid/widget/TextView;

    invoke-direct {p0}, Landroid/animation/AnimatorListenerAdapter;-><init>()V

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroid/animation/Animator;)V
    .locals 3

    iget p1, p0, La7/n;->e:I

    iget-object v0, p0, La7/n;->k:La7/o;

    iput p1, v0, La7/o;->h:I

    const/4 p1, 0x0

    iput-object p1, v0, La7/o;->f:Landroid/animation/Animator;

    iget-object v1, p0, La7/n;->h:Landroid/widget/TextView;

    if-eqz v1, :cond_0

    const/4 v2, 0x4

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget v1, p0, La7/n;->i:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object v0, v0, La7/o;->l:Landroidx/appcompat/widget/AppCompatTextView;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    iget-object p0, p0, La7/n;->j:Landroid/widget/TextView;

    if-eqz p0, :cond_1

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setTranslationY(F)V

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    :cond_1
    return-void
.end method

.method public final onAnimationStart(Landroid/animation/Animator;)V
    .locals 0

    iget-object p0, p0, La7/n;->j:Landroid/widget/TextView;

    if-eqz p0, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    return-void
.end method
