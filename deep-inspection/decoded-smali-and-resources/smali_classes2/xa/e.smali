.class public final Lxa/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/appcompat/widget/v2;
.implements Landroidx/picker/widget/b;


# instance fields
.field public final synthetic e:Lxa/l;

.field public final synthetic h:Lva/a;


# direct methods
.method public synthetic constructor <init>(Lva/a;Lxa/l;)V
    .locals 0

    iput-object p1, p0, Lxa/e;->h:Lva/a;

    iput-object p2, p0, Lxa/e;->e:Lxa/l;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Ln2/c;Z)V
    .locals 6

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->INSTANCE:Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;

    iget-object v1, p0, Lxa/e;->e:Lxa/l;

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v1, Lxa/l;->m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    const/4 v4, 0x0

    if-eqz v3, :cond_6

    invoke-virtual {v0, v2, v3}, Lcom/honeyspace/ui/common/util/InputMethodManagerHelper;->hideKeyboard(Landroid/content/Context;Landroid/view/View;)V

    iget-object v0, v1, Lxa/l;->o:Ljava/util/LinkedHashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {v2, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-interface {v0, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    :goto_0
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_1

    iget-boolean p1, v1, Lxa/l;->t:Z

    if-nez p1, :cond_1

    iget-object p0, p0, Lxa/e;->h:Lva/a;

    iget-object p1, p0, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    const-string v5, ""

    invoke-virtual {p1, v5, v3}, Landroidx/appcompat/widget/SearchView;->u(Ljava/lang/String;Z)V

    iget-object p1, p0, Lva/a;->n:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object p1, p0, Lva/a;->o:Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    const/16 v5, 0x8

    invoke-virtual {p1, v5}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {p0, v3}, Landroidx/appcompat/widget/SearchView;->setIconified(Z)V

    :cond_1
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p0

    if-gt p0, v3, :cond_2

    invoke-virtual {v1}, Lxa/l;->f()V

    :cond_2
    if-eqz p2, :cond_3

    iget p0, v1, Lxa/l;->p:I

    add-int/2addr p0, v3

    goto :goto_1

    :cond_3
    iget p0, v1, Lxa/l;->p:I

    add-int/lit8 p0, p0, -0x1

    :goto_1
    iput p0, v1, Lxa/l;->p:I

    iget-object p0, v1, Lxa/l;->l:Lva/a;

    if-eqz p0, :cond_5

    iget-object p0, p0, Lva/a;->n:Landroid/widget/TextView;

    const-string p1, "appsPickerContainerViewBinding.selectCountText"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iget p1, v1, Lxa/l;->p:I

    if-lez p1, :cond_4

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget p2, v1, Lxa/l;->p:I

    new-array v0, v3, [Ljava/lang/Object;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    aput-object v1, v0, v2

    const v1, 0x7f110008

    invoke-virtual {p1, v1, p2, v0}, Landroid/content/res/Resources;->getQuantityString(II[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_2

    :cond_4
    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f1302b1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_2
    return-void

    :cond_5
    const-string p0, "appsPickerContainerViewBinding"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_6
    const-string p0, "appPickerView"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4
.end method

.method public b(Z)V
    .locals 0

    return-void
.end method

.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 7

    const-string v0, "newText"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lxa/e;->h:Lva/a;

    iget-object v1, v0, Lva/a;->n:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    const-string v1, "Text submit"

    iget-object p0, p0, Lxa/e;->e:Lxa/l;

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    const-string v5, "appPickerView"

    const/4 v6, 0x0

    if-eqz v1, :cond_2

    iget-object v1, p0, Lxa/l;->m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    if-eqz v1, :cond_1

    const-string v5, ""

    invoke-virtual {v1, v5}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->setMainViewTitle(Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6

    :cond_2
    iget-object v1, p0, Lxa/l;->m:Landroidx/picker/widget/SeslAppPickerSelectLayout;

    if-eqz v1, :cond_5

    invoke-virtual {v1, v6}, Landroidx/picker/widget/SeslAppPickerSelectLayout;->setMainViewTitle(Ljava/lang/String;)V

    :goto_1
    invoke-virtual {p0, p1}, Lxa/l;->d(Ljava/lang/String;)V

    iget-object p0, v0, Lva/a;->o:Lcom/honeyspace/ui/honeypots/appspicker/presentation/AppsPickerVoiceSearch;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    if-lez p1, :cond_3

    move p1, v3

    goto :goto_2

    :cond_3
    move p1, v4

    :goto_2
    if-eqz p1, :cond_4

    goto :goto_3

    :cond_4
    move v2, v4

    :goto_3
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return v3

    :cond_5
    invoke-static {v5}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v6
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 2

    const-string v0, "query"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "Text changed "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lxa/e;->e:Lxa/l;

    invoke-static {v1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Lxa/l;->d(Ljava/lang/String;)V

    const/4 p1, 0x0

    iput-boolean p1, v1, Lxa/l;->t:Z

    iget-object p0, p0, Lxa/e;->h:Lva/a;

    iget-object p0, p0, Lva/a;->m:Landroidx/appcompat/widget/SearchView;

    invoke-virtual {p0}, Landroidx/appcompat/widget/SearchView;->clearFocus()V

    const/4 p0, 0x1

    return p0
.end method
