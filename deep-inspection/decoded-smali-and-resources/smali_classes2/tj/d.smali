.class public final Ltj/d;
.super Landroidx/recyclerview/widget/k1;
.source "SourceFile"


# instance fields
.field public e:Ljava/util/ArrayList;

.field public final h:Landroid/content/Context;

.field public final i:Lr6/c;

.field public final j:Ltj/c;

.field public final k:Landroidx/recyclerview/widget/n0;

.field public final l:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lqj/l;)V
    .locals 2

    invoke-direct {p0}, Landroidx/recyclerview/widget/k1;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltj/d;->e:Ljava/util/ArrayList;

    new-instance v0, Lr6/c;

    const/16 v1, 0x9

    invoke-direct {v0, v1}, Lr6/c;-><init>(I)V

    iput-object v0, p0, Ltj/d;->i:Lr6/c;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ltj/d;->l:Ljava/util/ArrayList;

    iput-object p1, p0, Ltj/d;->h:Landroid/content/Context;

    iput-object p2, p0, Ltj/d;->j:Ltj/c;

    new-instance p2, Luj/a;

    invoke-direct {p2, p1, p0}, Luj/a;-><init>(Landroid/content/Context;Ltj/d;)V

    new-instance p1, Landroidx/recyclerview/widget/n0;

    invoke-direct {p1, p2}, Landroidx/recyclerview/widget/n0;-><init>(Landroidx/recyclerview/widget/l0;)V

    iput-object p1, p0, Ltj/d;->k:Landroidx/recyclerview/widget/n0;

    return-void
.end method


# virtual methods
.method public final a(II)V
    .locals 2

    if-ne p1, p2, :cond_0

    return-void

    :cond_0
    if-ltz p2, :cond_2

    iget-object v0, p0, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge p2, v0, :cond_2

    if-ltz p1, :cond_2

    iget-object v0, p0, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lyj/b;

    iget-object v1, p0, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    iget-object p0, p0, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {p0, p2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final getItemCount()I
    .locals 0

    iget-object p0, p0, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    return p0
.end method

.method public final getItemId(I)J
    .locals 0

    int-to-long p0, p1

    return-wide p0
.end method

.method public final onBindViewHolder(Landroidx/recyclerview/widget/t2;I)V
    .locals 6

    check-cast p1, Ltj/e;

    iget-object v0, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    iget-object v0, p0, Ltj/d;->l:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lyj/b;

    sget-boolean v1, Lxj/a;->j:Z

    iget-object v2, p0, Ltj/d;->h:Landroid/content/Context;

    if-eqz v1, :cond_0

    iget-object v1, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0709cd

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v3

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f0709c9

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelOffset(I)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5, v4, v5}, Landroid/view/View;->setPadding(IIII)V

    :cond_0
    iget-object v1, v0, Lyj/b;->n:Ljava/lang/String;

    iget-object v3, p1, Ltj/e;->h:Landroid/widget/TextView;

    if-nez v1, :cond_1

    const v1, 0x7f13039a

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    :cond_1
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    iget-object v1, p0, Ltj/d;->e:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lyj/b;

    iget-object p2, p2, Lyj/b;->n:Ljava/lang/String;

    iget-object v1, p0, Ltj/d;->i:Lr6/c;

    invoke-virtual {v1, p2}, Lr6/c;->i(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    if-nez v3, :cond_2

    iget v3, v0, Lyj/b;->h:I

    iget-object v4, v0, Lyj/b;->k:Landroid/content/ComponentName;

    iget-boolean v5, v0, Lyj/b;->l:Z

    iget v0, v0, Lyj/b;->j:I

    invoke-static {v2, v3, v4, v5, v0}, Lhi/a;->w(Landroid/content/Context;ILandroid/content/ComponentName;ZI)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v1, v3, p2}, Lr6/c;->j(Landroid/graphics/Bitmap;Ljava/lang/String;)V

    :cond_2
    iget-object p2, p1, Ltj/e;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/view/widget/MaskingPreview;

    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    const v0, 0x7f130366

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-static {v2}, Lhk/y;->l(Landroid/content/Context;)Z

    move-result p2

    iget-object v0, p1, Ltj/e;->k:Landroid/view/View;

    if-eqz p2, :cond_3

    const p2, 0x7f080107

    invoke-virtual {v2, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_3
    const p2, 0x7f080108

    invoke-virtual {v2, p2}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    iget-object p2, p1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    new-instance v0, Landroidx/picker/widget/x0;

    const/4 v1, 0x2

    invoke-direct {v0, v1, p0}, Landroidx/picker/widget/x0;-><init>(ILjava/lang/Object;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    new-instance p2, Landroidx/picker/widget/f;

    const/4 v0, 0x4

    invoke-direct {p2, v0, p0, p1}, Landroidx/picker/widget/f;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iget-object p0, p1, Ltj/e;->i:Landroid/view/View;

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method public final onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/t2;
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const p2, 0x7f0d01ca

    const/4 v0, 0x0

    invoke-virtual {p0, p2, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    new-instance p1, Ltj/e;

    invoke-direct {p1, p0}, Ltj/e;-><init>(Landroid/view/View;)V

    return-object p1
.end method
