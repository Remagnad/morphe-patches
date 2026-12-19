.class public Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;
.super Landroidx/preference/Preference;
.source "SourceFile"

# interfaces
.implements Landroidx/appcompat/widget/u3;
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public d0:I

.field public e0:I

.field public final f0:Ljava/lang/String;

.field public final g0:Ljava/lang/String;

.field public h0:Landroid/widget/Toast;

.field public i0:Landroid/view/View;

.field public j0:Landroidx/appcompat/widget/SeslSeekBar;

.field public final k0:Ljava/lang/String;

.field public l0:Lzj/b;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 11
    invoke-direct {p0, p1, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    const/4 v0, 0x0

    .line 10
    invoke-direct {p0, p1, p2, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    const/4 v0, 0x0

    .line 9
    invoke-direct {p0, p1, p2, p3, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .locals 0

    .line 1
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const p1, 0x7f0d0092

    .line 2
    iput p1, p0, Landroidx/preference/Preference;->M:I

    .line 3
    iget-object p1, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    .line 4
    sget-object p3, Lai/f;->a:[I

    const/4 p4, 0x0

    invoke-virtual {p1, p2, p3, p4, p4}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x5

    .line 5
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->g0:Ljava/lang/String;

    const/4 p2, 0x3

    .line 6
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->f0:Ljava/lang/String;

    const/16 p2, 0x8

    .line 7
    invoke-virtual {p1, p2}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->k0:Ljava/lang/String;

    .line 8
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    return-void
.end method


# virtual methods
.method public final B(Ljava/lang/Object;Z)V
    .locals 0

    if-eqz p2, :cond_0

    iget p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->k(I)I

    move-result p1

    goto :goto_0

    :cond_0
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    :goto_0
    const/4 p2, 0x1

    invoke-virtual {p0, p1, p2}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->X(IZ)V

    return-void
.end method

.method public final X(IZ)V
    .locals 1

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    if-le p1, v0, :cond_0

    move p1, v0

    :cond_0
    if-gez p1, :cond_1

    const/4 p1, 0x0

    :cond_1
    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    if-eq p1, v0, :cond_2

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    invoke-virtual {p0, p1}, Landroidx/preference/Preference;->D(I)V

    if-eqz p2, :cond_2

    invoke-virtual {p0}, Landroidx/preference/Preference;->q()V

    :cond_2
    return-void
.end method

.method public final Y(Landroidx/appcompat/widget/SeslSeekBar;)V
    .locals 2

    invoke-virtual {p1}, Landroidx/appcompat/widget/j3;->getProgress()I

    move-result v0

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    if-eq v0, v1, :cond_1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroidx/preference/Preference;->a(Ljava/io/Serializable;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->X(IZ)V

    goto :goto_0

    :cond_0
    iget p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    invoke-virtual {p1, p0}, Landroidx/appcompat/widget/j3;->setProgress(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final d()V
    .locals 2

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->l0:Lzj/b;

    if-eqz v0, :cond_1

    iget-object p0, p0, Landroidx/preference/Preference;->s:Ljava/lang/String;

    check-cast v0, Lqj/e;

    const v1, 0x7f1300d3

    iget-object v0, v0, Lqj/e;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    iget p0, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->o:I

    if-nez p0, :cond_0

    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->d()V

    goto :goto_0

    :cond_0
    iget-object p0, v0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->d()V

    :cond_1
    :goto_0
    return-void
.end method

.method public final e(Landroidx/appcompat/widget/SeslSeekBar;)V
    .locals 4

    invoke-virtual {p1}, Landroidx/appcompat/widget/j3;->getProgress()I

    move-result v0

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    if-eq v0, v1, :cond_0

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->Y(Landroidx/appcompat/widget/SeslSeekBar;)V

    :cond_0
    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->l0:Lzj/b;

    if-eqz p1, :cond_6

    iget-object p0, p0, Landroidx/preference/Preference;->s:Ljava/lang/String;

    check-cast p1, Lqj/e;

    const v0, 0x7f1300d3

    iget-object p1, p1, Lqj/e;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "EG_114"

    if-eqz v0, :cond_4

    sget p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->F:I

    iget p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->o:I

    if-nez p0, :cond_1

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->getHandlePos()I

    move-result p0

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    goto :goto_0

    :cond_1
    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->getHandlePos()I

    move-result p0

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    :goto_0
    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget v2, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    invoke-static {p0, v0, v2}, Lk9/c;->b0(Landroid/content/Context;II)I

    move-result p0

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    if-eq p0, v0, :cond_2

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->n:I

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandlePos(I)V

    :cond_2
    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    int-to-long v2, v0

    const-string v0, "EG_1173"

    invoke-static {p0, v1, v0, v2, v3}, Lgi/k;->P(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleTransparency(I)V

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    invoke-virtual {p0, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleTransparency(I)V

    iget p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->o:I

    if-nez p0, :cond_3

    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->c()V

    goto :goto_1

    :cond_3
    iget-object p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->c()V

    :goto_1
    iget p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->r:I

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleColor(I)V

    iget-object v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleColor(I)V

    iget p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->m:I

    if-eq p0, v0, :cond_6

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    invoke-static {p0, v0}, Lhk/y;->o(Landroid/content/Context;I)F

    move-result p0

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->A:F

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->A:F

    invoke-static {}, Loc/a;->r()Loc/a;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "setHandlerSize size : "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "Edge.SettingProviderUtils"

    invoke-static {p0, v1, v2}, Loc/a;->D(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v2, "handler_size"

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Float;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->i:Landroid/net/Uri;

    invoke-virtual {p0, v0, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    iget p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->m:I

    goto :goto_2

    :cond_4
    const v0, 0x7f1300d5

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "handler_transparency"

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object v0, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->j:Landroid/net/Uri;

    invoke-virtual {p0, v0, v2}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    iget p1, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    int-to-long v2, p1

    const-string p1, "EG_1174"

    invoke-static {p0, v1, p1, v2, v3}, Lgi/k;->P(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;J)V

    goto :goto_2

    :cond_5
    const v0, 0x7f1300d9

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    iget p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    iget v0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->x:I

    if-eq p0, v0, :cond_6

    iput p0, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->x:I

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    iget p1, p1, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const-string v1, "handler_width_key"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    sget-object p1, Lcom/samsung/app/honeyspace/edge/settings/EdgeSettingProvider;->q:Landroid/net/Uri;

    invoke-virtual {p0, p1, v0}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    :cond_6
    :goto_2
    return-void
.end method

.method public final j(Landroidx/appcompat/widget/SeslSeekBar;IZ)V
    .locals 2

    if-eqz p3, :cond_4

    invoke-virtual {p0, p1}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->Y(Landroidx/appcompat/widget/SeslSeekBar;)V

    iget-object p3, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->l0:Lzj/b;

    if-eqz p3, :cond_4

    iget-object v0, p0, Landroidx/preference/Preference;->s:Ljava/lang/String;

    check-cast p3, Lqj/e;

    const v1, 0x7f1300d3

    iget-object p3, p3, Lqj/e;->a:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;

    invoke-virtual {p3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget v0, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->t:I

    iget v1, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->u:I

    sub-int/2addr v0, v1

    mul-int/2addr v0, p2

    div-int/lit8 v0, v0, 0x64

    add-int/2addr v0, v1

    iput v0, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    iget-object p2, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {p2, v0}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleSize(I)V

    iget-object p2, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iget p3, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->p:I

    invoke-virtual {p2, p3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleSize(I)V

    goto :goto_0

    :cond_0
    const v1, 0x7f1300d5

    invoke-virtual {p3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iput p2, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    iget-object v0, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p2}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleTransparency(I)V

    iget-object p2, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iget p3, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->q:I

    invoke-virtual {p2, p3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleTransparency(I)V

    goto :goto_0

    :cond_1
    const v1, 0x7f1300d9

    invoke-virtual {p3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    iput p2, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    iget-object v0, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->e:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    invoke-virtual {v0, p2}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleWidth(I)V

    iget-object p2, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->i:Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;

    iget p3, p3, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleSettings;->w:I

    invoke-virtual {p2, p3}, Lcom/samsung/app/honeyspace/edge/cocktailsettings/HandleListLayout;->setHandleWidth(I)V

    :cond_2
    :goto_0
    iget-object p2, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    invoke-static {p2}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object p2

    iget-boolean p2, p2, Lhk/a;->b:Z

    if-eqz p2, :cond_3

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->k0:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_3
    invoke-virtual {p1}, Landroidx/appcompat/widget/j3;->getProgress()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :cond_4
    :goto_1
    return-void
.end method

.method public final m()Ljava/lang/CharSequence;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 1

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p0

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    return v0

    :cond_0
    const p0, 0x7f0a0486

    invoke-virtual {p1, p0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/SeekBar;

    if-nez p0, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0, p2, p3}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p0

    return p0
.end method

.method public u(Ls2/c0;)V
    .locals 2

    invoke-super {p0, p1}, Landroidx/preference/Preference;->u(Ls2/c0;)V

    const v0, 0x7f0a043c

    invoke-virtual {p1, v0}, Ls2/c0;->q(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->i0:Landroid/view/View;

    const v0, 0x7f0a0486

    invoke-virtual {p1, v0}, Ls2/c0;->q(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SeslSeekBar;

    iput-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->j0:Landroidx/appcompat/widget/SeslSeekBar;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/j3;->setMode(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->j0:Landroidx/appcompat/widget/SeslSeekBar;

    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/SeslSeekBar;->setOnSeekBarChangeListener(Landroidx/appcompat/widget/u3;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->j0:Landroidx/appcompat/widget/SeslSeekBar;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/j3;->setMax(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->j0:Landroidx/appcompat/widget/SeslSeekBar;

    iget v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/j3;->setProgress(I)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->j0:Landroidx/appcompat/widget/SeslSeekBar;

    invoke-virtual {p0}, Landroidx/preference/Preference;->o()Z

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setEnabled(Z)V

    const v0, 0x7f0a02cc

    invoke-virtual {p1, v0}, Ls2/c0;->q(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const v1, 0x7f0a0439

    invoke-virtual {p1, v1}, Ls2/c0;->q(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->f0:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->g0:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->j0:Landroidx/appcompat/widget/SeslSeekBar;

    iget-object v0, p0, Landroidx/preference/Preference;->e:Landroid/content/Context;

    invoke-static {v0}, Lhk/a;->a(Landroid/content/Context;)Lhk/a;

    move-result-object v0

    iget-boolean v0, v0, Lhk/a;->b:Z

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->k0:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Landroidx/appcompat/widget/j3;->getProgress()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    :goto_0
    return-void
.end method

.method public final x(Landroid/content/res/TypedArray;I)Ljava/lang/Object;
    .locals 0

    const/4 p0, 0x0

    invoke-virtual {p1, p2, p0}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0
.end method

.method public final y(Landroid/os/Parcelable;)V
    .locals 2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lwj/d;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroidx/preference/Preference;->y(Landroid/os/Parcelable;)V

    return-void

    :cond_0
    check-cast p1, Lwj/d;

    invoke-virtual {p1}, Landroid/view/AbsSavedState;->getSuperState()Landroid/os/Parcelable;

    move-result-object v0

    invoke-super {p0, v0}, Landroidx/preference/Preference;->y(Landroid/os/Parcelable;)V

    iget v0, p1, Lwj/d;->e:I

    iput v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    iget p1, p1, Lwj/d;->h:I

    iput p1, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    invoke-virtual {p0}, Landroidx/preference/Preference;->q()V

    return-void
.end method

.method public final z()Landroid/os/Parcelable;
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/preference/Preference;->S:Z

    sget-object v0, Landroid/view/AbsSavedState;->EMPTY_STATE:Landroid/view/AbsSavedState;

    iget-boolean v1, p0, Landroidx/preference/Preference;->z:Z

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Lwj/d;

    invoke-direct {v1, v0}, Lwj/d;-><init>(Landroid/view/AbsSavedState;)V

    iget v0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->d0:I

    iput v0, v1, Lwj/d;->e:I

    iget p0, p0, Lcom/samsung/app/honeyspace/edge/cocktailsettings/widget/SeekBarPreference;->e0:I

    iput p0, v1, Lwj/d;->h:I

    return-object v1
.end method
