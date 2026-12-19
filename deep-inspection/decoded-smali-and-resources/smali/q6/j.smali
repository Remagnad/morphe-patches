.class public abstract Lq6/j;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final A:I

.field public static final B:I

.field public static final C:I

.field public static final D:I

.field public static final E:[I

.field public static final F:[I

.field public static final G:[I

.field public static final H:[I

.field public static final I:[I

.field public static final J:[I

.field public static final z:Lo1/a;


# instance fields
.field public a:Lw6/k;

.field public b:Lw6/h;

.field public c:Landroid/graphics/drawable/Drawable;

.field public d:Lq6/a;

.field public e:Landroid/graphics/drawable/LayerDrawable;

.field public f:Z

.field public g:Z

.field public h:F

.field public i:F

.field public j:F

.field public k:I

.field public l:Landroid/animation/Animator;

.field public m:Le6/c;

.field public n:Le6/c;

.field public o:F

.field public p:F

.field public q:I

.field public r:I

.field public final s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

.field public final t:Lj4/c;

.field public final u:Landroid/graphics/Rect;

.field public final v:Landroid/graphics/RectF;

.field public final w:Landroid/graphics/RectF;

.field public final x:Landroid/graphics/Matrix;

.field public y:Lk0/g;


# direct methods
.method public static constructor <clinit>()V
    .locals 3

    sget-object v0, Le6/a;->c:Lo1/a;

    sput-object v0, Lq6/j;->z:Lo1/a;

    const v0, 0x7f0403a9

    sput v0, Lq6/j;->A:I

    const v0, 0x7f0403b9

    sput v0, Lq6/j;->B:I

    const v0, 0x7f0403ac

    sput v0, Lq6/j;->C:I

    const v0, 0x7f0403b7

    sput v0, Lq6/j;->D:I

    const/4 v0, 0x2

    new-array v1, v0, [I

    fill-array-data v1, :array_0

    sput-object v1, Lq6/j;->E:[I

    const/4 v1, 0x3

    new-array v1, v1, [I

    fill-array-data v1, :array_1

    sput-object v1, Lq6/j;->F:[I

    new-array v1, v0, [I

    fill-array-data v1, :array_2

    sput-object v1, Lq6/j;->G:[I

    new-array v0, v0, [I

    fill-array-data v0, :array_3

    sput-object v0, Lq6/j;->H:[I

    const/4 v0, 0x1

    new-array v0, v0, [I

    const/4 v1, 0x0

    const v2, 0x101009e

    aput v2, v0, v1

    sput-object v0, Lq6/j;->I:[I

    new-array v0, v1, [I

    sput-object v0, Lq6/j;->J:[I

    return-void

    :array_0
    .array-data 4
        0x10100a7
        0x101009e
    .end array-data

    :array_1
    .array-data 4
        0x1010367
        0x101009c
        0x101009e
    .end array-data

    :array_2
    .array-data 4
        0x101009c
        0x101009e
    .end array-data

    :array_3
    .array-data 4
        0x1010367
        0x101009e
    .end array-data
.end method

.method public constructor <init>(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Lj4/c;)V
    .locals 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lq6/j;->g:Z

    const/high16 v1, 0x3f800000    # 1.0f

    iput v1, p0, Lq6/j;->p:F

    const/4 v1, 0x0

    iput v1, p0, Lq6/j;->r:I

    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lq6/j;->u:Landroid/graphics/Rect;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lq6/j;->v:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lq6/j;->w:Landroid/graphics/RectF;

    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    iput-object v2, p0, Lq6/j;->x:Landroid/graphics/Matrix;

    iput-object p1, p0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iput-object p2, p0, Lq6/j;->t:Lj4/c;

    new-instance p2, Lw8/h0;

    const/16 v2, 0xb

    invoke-direct {p2, v2}, Lw8/h0;-><init>(I)V

    new-instance v2, Lq6/h;

    move-object v3, p0

    check-cast v3, Lq6/l;

    const/4 v4, 0x2

    invoke-direct {v2, v3, v4}, Lq6/h;-><init>(Lq6/l;I)V

    invoke-static {v2}, Lq6/j;->d(Lq6/h;)Landroid/animation/ValueAnimator;

    move-result-object v2

    sget-object v4, Lq6/j;->E:[I

    invoke-virtual {p2, v4, v2}, Lw8/h0;->f([ILandroid/animation/ValueAnimator;)V

    new-instance v2, Lq6/h;

    invoke-direct {v2, v3, v0}, Lq6/h;-><init>(Lq6/l;I)V

    invoke-static {v2}, Lq6/j;->d(Lq6/h;)Landroid/animation/ValueAnimator;

    move-result-object v2

    sget-object v4, Lq6/j;->F:[I

    invoke-virtual {p2, v4, v2}, Lw8/h0;->f([ILandroid/animation/ValueAnimator;)V

    new-instance v2, Lq6/h;

    invoke-direct {v2, v3, v0}, Lq6/h;-><init>(Lq6/l;I)V

    invoke-static {v2}, Lq6/j;->d(Lq6/h;)Landroid/animation/ValueAnimator;

    move-result-object v2

    sget-object v4, Lq6/j;->G:[I

    invoke-virtual {p2, v4, v2}, Lw8/h0;->f([ILandroid/animation/ValueAnimator;)V

    new-instance v2, Lq6/h;

    invoke-direct {v2, v3, v0}, Lq6/h;-><init>(Lq6/l;I)V

    invoke-static {v2}, Lq6/j;->d(Lq6/h;)Landroid/animation/ValueAnimator;

    move-result-object v0

    sget-object v2, Lq6/j;->H:[I

    invoke-virtual {p2, v2, v0}, Lw8/h0;->f([ILandroid/animation/ValueAnimator;)V

    new-instance v0, Lq6/h;

    const/4 v2, 0x3

    invoke-direct {v0, v3, v2}, Lq6/h;-><init>(Lq6/l;I)V

    invoke-static {v0}, Lq6/j;->d(Lq6/h;)Landroid/animation/ValueAnimator;

    move-result-object v0

    sget-object v2, Lq6/j;->I:[I

    invoke-virtual {p2, v2, v0}, Lw8/h0;->f([ILandroid/animation/ValueAnimator;)V

    new-instance v0, Lq6/h;

    invoke-direct {v0, v3, v1}, Lq6/h;-><init>(Lq6/l;I)V

    invoke-static {v0}, Lq6/j;->d(Lq6/h;)Landroid/animation/ValueAnimator;

    move-result-object v0

    sget-object v1, Lq6/j;->J:[I

    invoke-virtual {p2, v1, v0}, Lw8/h0;->f([ILandroid/animation/ValueAnimator;)V

    invoke-virtual {p1}, Landroid/view/View;->getRotation()F

    move-result p1

    iput p1, p0, Lq6/j;->o:F

    return-void
.end method

.method public static d(Lq6/h;)Landroid/animation/ValueAnimator;
    .locals 3

    new-instance v0, Landroid/animation/ValueAnimator;

    invoke-direct {v0}, Landroid/animation/ValueAnimator;-><init>()V

    sget-object v1, Lq6/j;->z:Lo1/a;

    invoke-virtual {v0, v1}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    const-wide/16 v1, 0x64

    invoke-virtual {v0, v1, v2}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    invoke-virtual {v0, p0}, Landroid/animation/Animator;->addListener(Landroid/animation/Animator$AnimatorListener;)V

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    const/4 p0, 0x2

    new-array p0, p0, [F

    fill-array-data p0, :array_0

    invoke-virtual {v0, p0}, Landroid/animation/ValueAnimator;->setFloatValues([F)V

    return-object v0

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public final a(Landroid/graphics/Matrix;F)V
    .locals 5

    invoke-virtual {p1}, Landroid/graphics/Matrix;->reset()V

    iget-object v0, p0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v1, p0, Lq6/j;->q:I

    if-eqz v1, :cond_0

    iget-object v1, p0, Lq6/j;->v:Landroid/graphics/RectF;

    iget-object v2, p0, Lq6/j;->w:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v0

    int-to-float v0, v0

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget v0, p0, Lq6/j;->q:I

    int-to-float v3, v0

    int-to-float v0, v0

    invoke-virtual {v2, v4, v4, v3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Landroid/graphics/Matrix$ScaleToFit;->CENTER:Landroid/graphics/Matrix$ScaleToFit;

    invoke-virtual {p1, v1, v2, v0}, Landroid/graphics/Matrix;->setRectToRect(Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/graphics/Matrix$ScaleToFit;)Z

    iget p0, p0, Lq6/j;->q:I

    int-to-float v0, p0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    int-to-float p0, p0

    div-float/2addr p0, v1

    invoke-virtual {p1, p2, p2, v0, p0}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    :cond_0
    return-void
.end method

.method public final b(Le6/c;FFF)Landroid/animation/AnimatorSet;
    .locals 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sget-object v1, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v2, 0x1

    new-array v3, v2, [F

    const/4 v4, 0x0

    aput p2, v3, v4

    iget-object p2, p0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-static {p2, v1, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-string v3, "opacity"

    invoke-virtual {p1, v3}, Le6/c;->d(Ljava/lang/String;)Le6/d;

    move-result-object v3

    invoke-virtual {v3, v1}, Le6/d;->a(Landroid/animation/ObjectAnimator;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v1, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    new-array v3, v2, [F

    aput p3, v3, v4

    invoke-static {p2, v1, v3}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-string v3, "scale"

    invoke-virtual {p1, v3}, Le6/c;->d(Ljava/lang/String;)Le6/d;

    move-result-object v5

    invoke-virtual {v5, v1}, Le6/d;->a(Landroid/animation/ObjectAnimator;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v1, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    new-array v5, v2, [F

    aput p3, v5, v4

    invoke-static {p2, v1, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object p3

    invoke-virtual {p1, v3}, Le6/c;->d(Ljava/lang/String;)Le6/d;

    move-result-object v1

    invoke-virtual {v1, p3}, Le6/d;->a(Landroid/animation/ObjectAnimator;)V

    invoke-virtual {v0, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p3, p0, Lq6/j;->x:Landroid/graphics/Matrix;

    invoke-virtual {p0, p3, p4}, Lq6/j;->a(Landroid/graphics/Matrix;F)V

    new-instance p4, Lr3/b;

    invoke-direct {p4}, Lr3/b;-><init>()V

    new-instance v1, Lq6/f;

    invoke-direct {v1, p0}, Lq6/f;-><init>(Lq6/j;)V

    new-array p0, v2, [Landroid/graphics/Matrix;

    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2, p3}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    aput-object v2, p0, v4

    invoke-static {p2, p4, v1, p0}, Landroid/animation/ObjectAnimator;->ofObject(Ljava/lang/Object;Landroid/util/Property;Landroid/animation/TypeEvaluator;[Ljava/lang/Object;)Landroid/animation/ObjectAnimator;

    move-result-object p0

    const-string p2, "iconScale"

    invoke-virtual {p1, p2}, Le6/c;->d(Ljava/lang/String;)Le6/d;

    move-result-object p1

    invoke-virtual {p1, p0}, Le6/d;->a(Landroid/animation/ObjectAnimator;)V

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance p0, Landroid/animation/AnimatorSet;

    invoke-direct {p0}, Landroid/animation/AnimatorSet;-><init>()V

    invoke-static {p0, v0}, Lk9/a;->l0(Landroid/animation/AnimatorSet;Ljava/util/ArrayList;)V

    return-object p0
.end method

.method public final c(FFFII)Landroid/animation/AnimatorSet;
    .locals 16

    move-object/from16 v1, p0

    new-instance v10, Landroid/animation/AnimatorSet;

    invoke-direct {v10}, Landroid/animation/AnimatorSet;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x2

    new-array v0, v12, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v13

    iget-object v14, v1, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v14}, Landroid/view/View;->getAlpha()F

    move-result v2

    invoke-virtual {v14}, Landroid/view/View;->getScaleX()F

    move-result v4

    invoke-virtual {v14}, Landroid/view/View;->getScaleY()F

    move-result v6

    iget v7, v1, Lq6/j;->p:F

    new-instance v9, Landroid/graphics/Matrix;

    iget-object v0, v1, Lq6/j;->x:Landroid/graphics/Matrix;

    invoke-direct {v9, v0}, Landroid/graphics/Matrix;-><init>(Landroid/graphics/Matrix;)V

    new-instance v15, Lq6/g;

    move-object v0, v15

    move/from16 v3, p1

    move/from16 v5, p2

    move/from16 v8, p3

    invoke-direct/range {v0 .. v9}, Lq6/g;-><init>(Lq6/j;FFFFFFFLandroid/graphics/Matrix;)V

    invoke-virtual {v13, v15}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v10, v11}, Lk9/a;->l0(Landroid/animation/AnimatorSet;Ljava/util/ArrayList;)V

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0b0080

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v1

    move/from16 v2, p4

    invoke-static {v0, v2}, Lxn/s;->a0(Landroid/content/Context;I)Landroid/util/TypedValue;

    move-result-object v0

    if-eqz v0, :cond_0

    iget v2, v0, Landroid/util/TypedValue;->type:I

    const/16 v3, 0x10

    if-ne v2, v3, :cond_0

    iget v1, v0, Landroid/util/TypedValue;->data:I

    :cond_0
    int-to-long v0, v1

    invoke-virtual {v10, v0, v1}, Landroid/animation/AnimatorSet;->setDuration(J)Landroid/animation/AnimatorSet;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    sget-object v1, Le6/a;->b:Lo1/b;

    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const/4 v4, 0x1

    move/from16 v5, p5

    invoke-virtual {v3, v5, v2, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v3

    if-nez v3, :cond_1

    goto/16 :goto_3

    :cond_1
    iget v1, v2, Landroid/util/TypedValue;->type:I

    const/4 v3, 0x3

    if-ne v1, v3, :cond_8

    iget-object v1, v2, Landroid/util/TypedValue;->string:Ljava/lang/CharSequence;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    const-string v5, "cubic-bezier"

    invoke-static {v1, v5}, Lt5/f;->w(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    const/4 v7, 0x0

    const-string v8, "path"

    if-nez v6, :cond_3

    invoke-static {v1, v8}, Lt5/f;->w(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_0

    :cond_2
    move v6, v7

    goto :goto_1

    :cond_3
    :goto_0
    move v6, v4

    :goto_1
    if-eqz v6, :cond_7

    invoke-static {v1, v5}, Lt5/f;->w(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/16 v2, 0xd

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x4

    if-ne v1, v2, :cond_4

    invoke-static {v0, v7}, Lt5/f;->o([Ljava/lang/String;I)F

    move-result v1

    invoke-static {v0, v4}, Lt5/f;->o([Ljava/lang/String;I)F

    move-result v2

    invoke-static {v0, v12}, Lt5/f;->o([Ljava/lang/String;I)F

    move-result v4

    invoke-static {v0, v3}, Lt5/f;->o([Ljava/lang/String;I)F

    move-result v0

    invoke-static {v1, v2, v4, v0}, La1/a;->b(FFFF)Landroid/view/animation/PathInterpolator;

    move-result-object v0

    goto :goto_2

    :cond_4
    new-instance v1, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Motion easing theme attribute must have 4 control points if using bezier curve format; instead got: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    array-length v0, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_5
    invoke-static {v1, v8}, Lt5/f;->w(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v2, 0x5

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ltm/a;->r(Ljava/lang/String;)Landroid/graphics/Path;

    move-result-object v0

    invoke-static {v0}, La1/a;->c(Landroid/graphics/Path;)Landroid/view/animation/PathInterpolator;

    move-result-object v0

    :goto_2
    move-object v1, v0

    goto :goto_3

    :cond_6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v2, "Invalid motion easing type: "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_7
    iget v1, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-static {v0, v1}, Landroid/view/animation/AnimationUtils;->loadInterpolator(Landroid/content/Context;I)Landroid/view/animation/Interpolator;

    move-result-object v1

    :goto_3
    invoke-virtual {v10, v1}, Landroid/animation/AnimatorSet;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    return-object v10

    :cond_8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Motion easing theme attribute must be an @interpolator resource for ?attr/motionEasing*Interpolator attributes or a string for ?attr/motionEasing* attributes."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public abstract e()F
.end method

.method public f(Landroid/graphics/Rect;)V
    .locals 4

    iget-boolean v0, p0, Lq6/j;->f:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lq6/j;->k:I

    iget-object v1, p0, Lq6/j;->s:Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-virtual {v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->getSizeDimension()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-boolean v1, p0, Lq6/j;->g:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lq6/j;->e()F

    move-result v1

    iget p0, p0, Lq6/j;->j:F

    add-float/2addr v1, p0

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    float-to-double v2, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int p0, v2

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, p0, v0, p0, v0}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method public abstract g(Landroid/content/res/ColorStateList;Landroid/graphics/PorterDuff$Mode;Landroid/content/res/ColorStateList;I)V
.end method

.method public abstract h()V
.end method

.method public abstract i()V
.end method

.method public abstract j([I)V
.end method

.method public abstract k(FFF)V
.end method

.method public final l()V
    .locals 0

    return-void
.end method

.method public m(Landroid/content/res/ColorStateList;)V
    .locals 0

    iget-object p0, p0, Lq6/j;->c:Landroid/graphics/drawable/Drawable;

    if-eqz p0, :cond_0

    invoke-static {p1}, Lzn/a;->V(Landroid/content/res/ColorStateList;)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-static {p0, p1}, Ls0/b;->h(Landroid/graphics/drawable/Drawable;Landroid/content/res/ColorStateList;)V

    :cond_0
    return-void
.end method

.method public final n(Lw6/k;)V
    .locals 2

    iput-object p1, p0, Lq6/j;->a:Lw6/k;

    iget-object v0, p0, Lq6/j;->b:Lw6/h;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Lw6/h;->setShapeAppearanceModel(Lw6/k;)V

    :cond_0
    iget-object v0, p0, Lq6/j;->c:Landroid/graphics/drawable/Drawable;

    instance-of v1, v0, Lw6/v;

    if-eqz v1, :cond_1

    check-cast v0, Lw6/v;

    invoke-interface {v0, p1}, Lw6/v;->setShapeAppearanceModel(Lw6/k;)V

    :cond_1
    iget-object p0, p0, Lq6/j;->d:Lq6/a;

    if-eqz p0, :cond_2

    iput-object p1, p0, Lq6/a;->o:Lw6/k;

    invoke-virtual {p0}, Landroid/graphics/drawable/Drawable;->invalidateSelf()V

    :cond_2
    return-void
.end method

.method public abstract o()Z
.end method

.method public abstract p()V
.end method

.method public final q()V
    .locals 9

    iget-object v0, p0, Lq6/j;->u:Landroid/graphics/Rect;

    invoke-virtual {p0, v0}, Lq6/j;->f(Landroid/graphics/Rect;)V

    iget-object v1, p0, Lq6/j;->e:Landroid/graphics/drawable/LayerDrawable;

    const-string v2, "Didn\'t initialize content background"

    invoke-static {v1, v2}, Lk9/a;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Lq6/j;->o()Z

    move-result v1

    iget-object v2, p0, Lq6/j;->t:Lj4/c;

    if-eqz v1, :cond_0

    new-instance v1, Landroid/graphics/drawable/InsetDrawable;

    iget-object v4, p0, Lq6/j;->e:Landroid/graphics/drawable/LayerDrawable;

    iget v5, v0, Landroid/graphics/Rect;->left:I

    iget v6, v0, Landroid/graphics/Rect;->top:I

    iget v7, v0, Landroid/graphics/Rect;->right:I

    iget v8, v0, Landroid/graphics/Rect;->bottom:I

    move-object v3, v1

    invoke-direct/range {v3 .. v8}, Landroid/graphics/drawable/InsetDrawable;-><init>(Landroid/graphics/drawable/Drawable;IIII)V

    iget-object p0, v2, Lj4/c;->h:Ljava/lang/Object;

    check-cast p0, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-static {p0, v1}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->b(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lq6/j;->e:Landroid/graphics/drawable/LayerDrawable;

    if-eqz p0, :cond_1

    iget-object v1, v2, Lj4/c;->h:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    invoke-static {v1, p0}, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->b(Lcom/google/android/material/floatingactionbutton/FloatingActionButton;Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_0
    iget p0, v0, Landroid/graphics/Rect;->left:I

    iget v1, v0, Landroid/graphics/Rect;->top:I

    iget v3, v0, Landroid/graphics/Rect;->right:I

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    iget-object v4, v2, Lj4/c;->h:Ljava/lang/Object;

    check-cast v4, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget-object v4, v4, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->r:Landroid/graphics/Rect;

    invoke-virtual {v4, p0, v1, v3, v0}, Landroid/graphics/Rect;->set(IIII)V

    iget-object v2, v2, Lj4/c;->h:Ljava/lang/Object;

    check-cast v2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;

    iget v4, v2, Lcom/google/android/material/floatingactionbutton/FloatingActionButton;->o:I

    add-int/2addr p0, v4

    add-int/2addr v1, v4

    add-int/2addr v3, v4

    add-int/2addr v0, v4

    invoke-virtual {v2, p0, v1, v3, v0}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method
