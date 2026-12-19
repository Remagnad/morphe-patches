.class public final Lxa/h;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/util/List;

.field public final synthetic i:Lxa/l;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;Lxa/l;I)V
    .locals 0

    iput p3, p0, Lxa/h;->e:I

    iput-object p1, p0, Lxa/h;->h:Ljava/util/List;

    iput-object p2, p0, Lxa/h;->i:Lxa/l;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Ln2/d;)Ljava/lang/Boolean;
    .locals 6

    iget v0, p0, Lxa/h;->e:I

    const/4 v1, 0x0

    iget-object v2, p0, Lxa/h;->i:Lxa/l;

    const/4 v3, 0x1

    iget-object p0, p0, Lxa/h;->h:Ljava/util/List;

    const-string v4, "it"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lmm/f;

    invoke-interface {p1}, Ln2/d;->o()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v5

    iget v5, v5, Ln2/c;->i:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object p0

    iget p0, p0, Ln2/c;->i:I

    invoke-virtual {v2}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object p1

    iget p1, p1, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->u:I

    if-eq p0, p1, :cond_1

    sget-object p0, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/AppPickerUtils;->isHomeFolder()Z

    move-result p0

    if-nez p0, :cond_1

    :cond_0
    move v1, v3

    :cond_1
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_0
    invoke-static {p1, v4}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lmm/f;

    invoke-interface {p1}, Ln2/d;->o()Ljava/lang/String;

    move-result-object v4

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object v5

    iget v5, v5, Ln2/c;->i:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Lmm/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p0, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object p0

    iget p0, p0, Ln2/c;->i:I

    invoke-virtual {v2}, Lxa/l;->c()Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;

    move-result-object v0

    iget v0, v0, Lcom/honeyspace/ui/honeypots/appspicker/viewmodel/AppsPickerViewModel;->u:I

    if-eq p0, v0, :cond_3

    sget-object p0, Lcom/honeyspace/common/utils/SemWrapper;->INSTANCE:Lcom/honeyspace/common/utils/SemWrapper;

    invoke-interface {p1}, Ln2/b;->f()Ln2/c;

    move-result-object p1

    iget p1, p1, Ln2/c;->i:I

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/SemWrapper;->isDualAppId(I)Z

    move-result p0

    if-nez p0, :cond_3

    sget-object p0, Lcom/honeyspace/common/utils/AppPickerUtils;->INSTANCE:Lcom/honeyspace/common/utils/AppPickerUtils;

    invoke-virtual {p0}, Lcom/honeyspace/common/utils/AppPickerUtils;->isHomeFolder()Z

    move-result p0

    if-nez p0, :cond_3

    :cond_2
    move v1, v3

    :cond_3
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lxa/h;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Ln2/d;

    invoke-virtual {p0, p1}, Lxa/h;->a(Ln2/d;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p1, Ln2/d;

    invoke-virtual {p0, p1}, Lxa/h;->a(Ln2/d;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
