.class public final Ls2/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/j;


# instance fields
.field public final synthetic e:Landroidx/preference/PreferenceGroup;

.field public final synthetic h:Landroidx/preference/b;


# direct methods
.method public constructor <init>(Landroidx/preference/b;Landroidx/preference/PreferenceGroup;)V
    .locals 0

    iput-object p1, p0, Ls2/r;->h:Landroidx/preference/b;

    iput-object p2, p0, Ls2/r;->e:Landroidx/preference/PreferenceGroup;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final d(Landroidx/preference/Preference;)Z
    .locals 1

    const p1, 0x7fffffff

    iget-object v0, p0, Ls2/r;->e:Landroidx/preference/PreferenceGroup;

    invoke-virtual {v0, p1}, Landroidx/preference/PreferenceGroup;->e0(I)V

    iget-object p0, p0, Ls2/r;->h:Landroidx/preference/b;

    iget-object p1, p0, Landroidx/preference/b;->l:Landroid/os/Handler;

    iget-object p0, p0, Landroidx/preference/b;->m:Landroidx/activity/e;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p1, p0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 p0, 0x1

    return p0
.end method
