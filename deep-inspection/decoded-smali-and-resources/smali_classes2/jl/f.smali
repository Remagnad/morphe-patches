.class public final Ljl/f;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/widget/LinearLayout;

.field public final b:Landroidx/appcompat/widget/AppCompatButton;

.field public final c:Landroid/view/View;

.field public final d:Landroidx/appcompat/widget/Toolbar;

.field public final e:Landroid/view/View;

.field public final f:Landroid/widget/LinearLayout;

.field public final g:Landroid/view/View;

.field public final h:Landroid/widget/ScrollView;

.field public final i:Landroid/widget/LinearLayout;

.field public final j:Landroid/widget/LinearLayout;

.field public final k:Landroidx/appcompat/widget/AppCompatRadioButton;

.field public final l:Landroid/widget/TextView;

.field public final m:Landroid/widget/LinearLayout;

.field public final n:Landroid/widget/LinearLayout;

.field public final o:Landroid/widget/LinearLayout;

.field public final p:Landroid/widget/TextView;

.field public final q:Landroid/widget/LinearLayout;

.field public final r:Landroidx/appcompat/widget/AppCompatRadioButton;

.field public final s:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatButton;Landroid/view/View;Landroidx/appcompat/widget/Toolbar;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatRadioButton;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatRadioButton;Landroid/widget/ImageView;)V
    .locals 2

    move-object v0, p0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move-object v1, p1

    iput-object v1, v0, Ljl/f;->a:Landroid/widget/LinearLayout;

    move-object v1, p2

    iput-object v1, v0, Ljl/f;->b:Landroidx/appcompat/widget/AppCompatButton;

    move-object v1, p3

    iput-object v1, v0, Ljl/f;->c:Landroid/view/View;

    move-object v1, p4

    iput-object v1, v0, Ljl/f;->d:Landroidx/appcompat/widget/Toolbar;

    move-object v1, p5

    iput-object v1, v0, Ljl/f;->e:Landroid/view/View;

    move-object v1, p6

    iput-object v1, v0, Ljl/f;->f:Landroid/widget/LinearLayout;

    move-object v1, p7

    iput-object v1, v0, Ljl/f;->g:Landroid/view/View;

    move-object v1, p8

    iput-object v1, v0, Ljl/f;->h:Landroid/widget/ScrollView;

    move-object v1, p9

    iput-object v1, v0, Ljl/f;->i:Landroid/widget/LinearLayout;

    move-object v1, p10

    iput-object v1, v0, Ljl/f;->j:Landroid/widget/LinearLayout;

    move-object v1, p11

    iput-object v1, v0, Ljl/f;->k:Landroidx/appcompat/widget/AppCompatRadioButton;

    move-object v1, p12

    iput-object v1, v0, Ljl/f;->l:Landroid/widget/TextView;

    move-object v1, p13

    iput-object v1, v0, Ljl/f;->m:Landroid/widget/LinearLayout;

    move-object/from16 v1, p14

    iput-object v1, v0, Ljl/f;->n:Landroid/widget/LinearLayout;

    move-object/from16 v1, p15

    iput-object v1, v0, Ljl/f;->o:Landroid/widget/LinearLayout;

    move-object/from16 v1, p16

    iput-object v1, v0, Ljl/f;->p:Landroid/widget/TextView;

    move-object/from16 v1, p17

    iput-object v1, v0, Ljl/f;->q:Landroid/widget/LinearLayout;

    move-object/from16 v1, p18

    iput-object v1, v0, Ljl/f;->r:Landroidx/appcompat/widget/AppCompatRadioButton;

    move-object/from16 v1, p19

    iput-object v1, v0, Ljl/f;->s:Landroid/widget/ImageView;

    return-void
.end method

.method public static a(Landroid/view/LayoutInflater;)Ljl/f;
    .locals 23

    const/4 v0, 0x0

    const/4 v1, 0x0

    const v2, 0x7f0d01c8

    move-object/from16 v3, p0

    invoke-virtual {v3, v2, v1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a00ca

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    if-eqz v2, :cond_0

    const v1, 0x7f0a027c

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object v5, v2

    check-cast v5, Landroidx/appcompat/widget/AppCompatButton;

    if-eqz v5, :cond_0

    const v1, 0x7f0a027d

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v6

    if-eqz v6, :cond_0

    const v1, 0x7f0a027e

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Landroidx/appcompat/widget/Toolbar;

    if-eqz v7, :cond_0

    const v1, 0x7f0a027f

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v8

    const v1, 0x7f0a0282

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Landroid/widget/LinearLayout;

    if-eqz v9, :cond_0

    const v1, 0x7f0a0283

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_0

    const v1, 0x7f0a0284

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object v11, v2

    check-cast v11, Landroid/widget/ScrollView;

    if-eqz v11, :cond_0

    const v1, 0x7f0a0286

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object v12, v2

    check-cast v12, Landroid/widget/LinearLayout;

    if-eqz v12, :cond_0

    const v1, 0x7f0a0319

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Landroid/widget/LinearLayout;

    if-eqz v13, :cond_0

    const v1, 0x7f0a031a

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object v14, v2

    check-cast v14, Landroidx/appcompat/widget/AppCompatRadioButton;

    if-eqz v14, :cond_0

    const v1, 0x7f0a031b

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object v15, v2

    check-cast v15, Landroid/widget/TextView;

    if-eqz v15, :cond_0

    const v1, 0x7f0a031c

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object/from16 v16, v2

    check-cast v16, Landroid/widget/LinearLayout;

    if-eqz v16, :cond_0

    const v1, 0x7f0a031d

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object/from16 v17, v1

    check-cast v17, Landroid/widget/LinearLayout;

    const v1, 0x7f0a031e

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object/from16 v18, v1

    check-cast v18, Landroid/widget/LinearLayout;

    const v1, 0x7f0a031f

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v1

    move-object/from16 v19, v1

    check-cast v19, Landroid/widget/TextView;

    const v1, 0x7f0a0321

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object/from16 v20, v2

    check-cast v20, Landroid/widget/LinearLayout;

    if-eqz v20, :cond_0

    const v1, 0x7f0a0322

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object/from16 v21, v2

    check-cast v21, Landroidx/appcompat/widget/AppCompatRadioButton;

    if-eqz v21, :cond_0

    const v1, 0x7f0a0323

    invoke-static {v1, v0}, Lt5/f;->k(ILandroid/view/View;)Landroid/view/View;

    move-result-object v2

    move-object/from16 v22, v2

    check-cast v22, Landroid/widget/ImageView;

    if-eqz v22, :cond_0

    new-instance v1, Ljl/f;

    move-object v3, v1

    move-object v4, v0

    check-cast v4, Landroid/widget/LinearLayout;

    invoke-direct/range {v3 .. v22}, Ljl/f;-><init>(Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatButton;Landroid/view/View;Landroidx/appcompat/widget/Toolbar;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/widget/ScrollView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatRadioButton;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroidx/appcompat/widget/AppCompatRadioButton;Landroid/widget/ImageView;)V

    return-object v1

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getResourceName(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/NullPointerException;

    const-string v2, "Missing required view with ID: "

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v1
.end method
