.class public final synthetic Lcom/honeyspace/transition/anim/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/dynamicanimation/animation/h;


# instance fields
.field public final synthetic e:Lcom/honeyspace/transition/anim/FlingSpringAnim;

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Landroidx/dynamicanimation/animation/o;

.field public final synthetic j:F

.field public final synthetic k:Landroid/content/Context;

.field public final synthetic l:F

.field public final synthetic m:Landroidx/dynamicanimation/animation/h;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/transition/anim/FlingSpringAnim;Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;FLandroid/content/Context;FLandroidx/dynamicanimation/animation/h;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/transition/anim/a;->e:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    iput-object p2, p0, Lcom/honeyspace/transition/anim/a;->h:Ljava/lang/Object;

    iput-object p3, p0, Lcom/honeyspace/transition/anim/a;->i:Landroidx/dynamicanimation/animation/o;

    iput p4, p0, Lcom/honeyspace/transition/anim/a;->j:F

    iput-object p5, p0, Lcom/honeyspace/transition/anim/a;->k:Landroid/content/Context;

    iput p6, p0, Lcom/honeyspace/transition/anim/a;->l:F

    iput-object p7, p0, Lcom/honeyspace/transition/anim/a;->m:Landroidx/dynamicanimation/animation/h;

    return-void
.end method


# virtual methods
.method public final onAnimationEnd(Landroidx/dynamicanimation/animation/k;ZFF)V
    .locals 11

    iget-object v0, p0, Lcom/honeyspace/transition/anim/a;->e:Lcom/honeyspace/transition/anim/FlingSpringAnim;

    iget-object v1, p0, Lcom/honeyspace/transition/anim/a;->h:Ljava/lang/Object;

    iget-object v2, p0, Lcom/honeyspace/transition/anim/a;->i:Landroidx/dynamicanimation/animation/o;

    iget v3, p0, Lcom/honeyspace/transition/anim/a;->j:F

    iget-object v4, p0, Lcom/honeyspace/transition/anim/a;->k:Landroid/content/Context;

    iget v5, p0, Lcom/honeyspace/transition/anim/a;->l:F

    iget-object v6, p0, Lcom/honeyspace/transition/anim/a;->m:Landroidx/dynamicanimation/animation/h;

    move-object v7, p1

    move v8, p2

    move v9, p3

    move v10, p4

    invoke-static/range {v0 .. v10}, Lcom/honeyspace/transition/anim/FlingSpringAnim;->a(Lcom/honeyspace/transition/anim/FlingSpringAnim;Ljava/lang/Object;Landroidx/dynamicanimation/animation/o;FLandroid/content/Context;FLandroidx/dynamicanimation/animation/h;Landroidx/dynamicanimation/animation/k;ZFF)V

    return-void
.end method
