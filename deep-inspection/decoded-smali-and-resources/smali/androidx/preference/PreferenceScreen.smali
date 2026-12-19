.class public final Landroidx/preference/PreferenceScreen;
.super Landroidx/preference/PreferenceGroup;
.source "SourceFile"


# instance fields
.field public final l0:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    const v0, 0x7f040427

    const v1, 0x101008b

    invoke-static {p1, v0, v1}, Lk9/c;->v(Landroid/content/Context;II)I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, p1, p2, v0, v1}, Landroidx/preference/PreferenceGroup;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/preference/PreferenceScreen;->l0:Z

    return-void
.end method


# virtual methods
.method public final v()V
    .locals 1

    iget-object v0, p0, Landroidx/preference/Preference;->t:Landroid/content/Intent;

    if-nez v0, :cond_1

    iget-object v0, p0, Landroidx/preference/Preference;->u:Ljava/lang/String;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Landroidx/preference/PreferenceGroup;->a0()I

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Landroidx/preference/Preference;->h:Ls2/z;

    iget-object p0, p0, Ls2/z;->j:Ls2/x;

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ls2/x;->a()V

    :cond_1
    :goto_0
    return-void
.end method
