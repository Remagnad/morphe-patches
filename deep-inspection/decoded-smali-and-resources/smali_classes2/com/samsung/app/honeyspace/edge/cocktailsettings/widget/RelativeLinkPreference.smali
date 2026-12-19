.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/RelativeLinkPreference;
.super Landroidx/preference/Preference;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const p1, 0x7f0d014b

    .line 2
    iput p1, p0, Landroidx/preference/Preference;->M:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 3
    invoke-direct {p0, p1, p2, p3}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const p1, 0x7f0d014b

    .line 4
    iput p1, p0, Landroidx/preference/Preference;->M:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 5
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const p1, 0x7f0d014b

    .line 6
    iput p1, p0, Landroidx/preference/Preference;->M:I

    return-void
.end method


# virtual methods
.method public final u(Ls2/c0;)V
    .locals 3

    const v0, 0x7f0a0427

    invoke-virtual {p1, v0}, Ls2/c0;->q(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    new-instance v1, Lf/f;

    const/16 v2, 0x9

    invoke-direct {v1, v2, p0}, Lf/f;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_0
    invoke-super {p0, p1}, Landroidx/preference/Preference;->u(Ls2/c0;)V

    return-void
.end method
