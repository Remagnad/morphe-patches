.class public final synthetic Lca/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ls2/j;


# instance fields
.field public final synthetic e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

.field public final synthetic h:Lf9/c1;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lf9/c1;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lca/a;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iput-object p2, p0, Lca/a;->h:Lf9/c1;

    return-void
.end method


# virtual methods
.method public final d(Landroidx/preference/Preference;)Z
    .locals 5

    sget v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->G:I

    iget-object v0, p0, Lca/a;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    const-string v1, "this$0"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lca/a;->h:Lf9/c1;

    const-string v1, "$data"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v1, "it"

    invoke-static {p1, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v1, p1

    check-cast v1, Landroidx/preference/SwitchPreferenceCompat;

    iget-boolean v2, v1, Landroidx/preference/TwoStatePreference;->d0:Z

    sget-object v3, Li9/c;->e:Li9/c;

    iget-object p1, p1, Landroidx/preference/Preference;->s:Ljava/lang/String;

    const-string v4, "preference.key"

    invoke-static {p1, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "502"

    invoke-static {v3, v2, p1}, Li9/c;->e(Ljava/lang/String;ILjava/lang/String;)V

    iget-boolean p1, v1, Landroidx/preference/TwoStatePreference;->d0:Z

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object v1

    const-string v2, "all_apps"

    invoke-virtual {v1, v2}, Landroidx/preference/PreferenceGroup;->Y(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object v1

    check-cast v1, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual {v0, v1}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->x(Landroidx/preference/SwitchPreferenceCompat;)V

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->u()Lf9/p1;

    move-result-object v0

    iget-object p0, p0, Lf9/c1;->a:Ljava/lang/String;

    invoke-virtual {v0, p0, p1}, Lf9/p1;->setSearchableEnable(Ljava/lang/String;Z)V

    const/4 p0, 0x1

    return p0
.end method
