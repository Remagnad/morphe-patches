.class public final Ls2/u;
.super Landroidx/activity/k;
.source "SourceFile"

# interfaces
.implements Lj3/e;


# instance fields
.field public final d:Landroidx/preference/PreferenceHeaderFragmentCompat;


# direct methods
.method public constructor <init>(Landroidx/preference/PreferenceHeaderFragmentCompat;)V
    .locals 1

    const-string v0, "caller"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Landroidx/activity/k;-><init>(Z)V

    iput-object p1, p0, Ls2/u;->d:Landroidx/preference/PreferenceHeaderFragmentCompat;

    invoke-virtual {p1}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    const-string p0, "SeslSlidingPaneLayout"

    const-string p1, "addPanelSlideListener not work on SESL5"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 4

    iget-object p0, p0, Ls2/u;->d:Landroidx/preference/PreferenceHeaderFragmentCompat;

    invoke-virtual {p0}, Landroidx/preference/PreferenceHeaderFragmentCompat;->k()Lj3/h;

    move-result-object p0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lj3/h;->D:Z

    const/4 v1, 0x1

    iput-boolean v1, p0, Lj3/h;->C:Z

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "remove_animations"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v1, :cond_0

    move v0, v1

    :cond_0
    xor-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lj3/h;->a(Z)Z

    return-void
.end method
