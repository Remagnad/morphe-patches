.class public final Li7/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final e:I

.field public h:Ljava/lang/CharSequence;

.field public i:I

.field public final j:I

.field public k:Landroid/view/View$OnClickListener;

.field public l:Lf/o;

.field public m:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 2
    iput v0, p0, Li7/b;->i:I

    .line 3
    iput v0, p0, Li7/b;->m:I

    .line 4
    sget-object v1, Le7/f;->b:[I

    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x1

    .line 5
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Li7/b;->h:Ljava/lang/CharSequence;

    const/4 p2, 0x0

    .line 6
    iput-object p2, p0, Li7/b;->k:Landroid/view/View$OnClickListener;

    const/4 p2, 0x2

    .line 7
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p2

    if-ltz p2, :cond_0

    const/16 v1, 0x8

    if-gt p2, v1, :cond_0

    .line 8
    iput p2, p0, Li7/b;->e:I

    .line 9
    invoke-virtual {p1, v0, v0}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result p2

    iput p2, p0, Li7/b;->j:I

    .line 10
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void

    .line 11
    :cond_0
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "Not a ButtonType"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public constructor <init>(Ljava/lang/String;Landroid/view/View$OnClickListener;I)V
    .locals 1

    .line 12
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 13
    iput v0, p0, Li7/b;->i:I

    .line 14
    iput v0, p0, Li7/b;->m:I

    .line 15
    iput-object p1, p0, Li7/b;->h:Ljava/lang/CharSequence;

    .line 16
    iput-object p2, p0, Li7/b;->k:Landroid/view/View$OnClickListener;

    .line 17
    iput p3, p0, Li7/b;->e:I

    .line 18
    iput v0, p0, Li7/b;->j:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Landroid/os/PersistableBundle;
    .locals 6

    new-instance v0, Landroid/os/PersistableBundle;

    invoke-direct {v0}, Landroid/os/PersistableBundle;-><init>()V

    const-string v1, "_text"

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Li7/b;->h:Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x32

    if-gt v3, v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/16 v4, 0x31

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v5

    const-string v2, "%s\u2026"

    invoke-static {v2, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "_type"

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Li7/b;->e:I

    packed-switch v2, :pswitch_data_0

    const-string v2, "OTHER"

    goto :goto_1

    :pswitch_0
    const-string v2, "STOP"

    goto :goto_1

    :pswitch_1
    const-string v2, "SKIP"

    goto :goto_1

    :pswitch_2
    const-string v2, "OPT_IN"

    goto :goto_1

    :pswitch_3
    const-string v2, "NEXT"

    goto :goto_1

    :pswitch_4
    const-string v2, "DONE"

    goto :goto_1

    :pswitch_5
    const-string v2, "CLEAR"

    goto :goto_1

    :pswitch_6
    const-string v2, "CANCEL"

    goto :goto_1

    :pswitch_7
    const-string v2, "ADD_ANOTHER"

    :goto_1
    invoke-virtual {v0, v1, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "_onClickCount"

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget p0, p0, Li7/b;->m:I

    invoke-virtual {v0, p1, p0}, Landroid/os/BaseBundle;->putInt(Ljava/lang/String;I)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final onClick(Landroid/view/View;)V
    .locals 2

    iget-object v0, p0, Li7/b;->k:Landroid/view/View$OnClickListener;

    if-eqz v0, :cond_0

    iget v1, p0, Li7/b;->m:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Li7/b;->m:I

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    :cond_0
    return-void
.end method
