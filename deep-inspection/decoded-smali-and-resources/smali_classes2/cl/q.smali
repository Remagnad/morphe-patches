.class public final Lcl/q;
.super Lcl/e;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;Lcl/g;)V
    .locals 1

    .line 12
    invoke-direct {p0, p1, p2}, Lcl/e;-><init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V

    .line 13
    iput-object p3, p0, Lcl/f;->e:Lcl/g;

    .line 14
    invoke-static {}, Luh/a;->G()Lbk/a;

    move-result-object p1

    .line 15
    invoke-interface {p3}, Lcl/g;->getObject()Ljava/lang/Object;

    move-result-object p2

    .line 16
    new-instance v0, Lcl/o;

    invoke-direct {v0}, Lcl/o;-><init>()V

    .line 17
    iget-object v0, v0, Lk/d;->c:Ljava/lang/Object;

    .line 18
    invoke-virtual {p1, p2, v0}, Lbk/a;->e(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 19
    invoke-static {}, Luh/a;->G()Lbk/a;

    move-result-object p1

    .line 20
    invoke-interface {p3}, Lcl/g;->getObject()Ljava/lang/Object;

    move-result-object p2

    .line 21
    new-instance p3, Lcl/p;

    invoke-direct {p3, p0}, Lcl/p;-><init>(Lcl/q;)V

    .line 22
    iget-object p0, p3, Lk/d;->c:Ljava/lang/Object;

    .line 23
    invoke-virtual {p1, p2, p0}, Lbk/a;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;Ljava/lang/Object;)V
    .locals 1

    .line 1
    invoke-direct {p0, p1, p2}, Lcl/e;-><init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V

    .line 2
    new-instance p1, Lcl/n;

    move-object p2, p3

    check-cast p2, Lcom/samsung/android/cocktailbar/SemAbsCocktailLoadablePanel;

    const/4 v0, 0x1

    invoke-direct {p1, v0, p2}, Lcl/n;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcl/f;->e:Lcl/g;

    .line 3
    invoke-static {}, Luh/a;->G()Lbk/a;

    move-result-object p1

    .line 4
    new-instance p2, Lcl/o;

    invoke-direct {p2}, Lcl/o;-><init>()V

    .line 5
    iget-object p2, p2, Lk/d;->c:Ljava/lang/Object;

    .line 6
    invoke-virtual {p1, p3, p2}, Lbk/a;->e(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 7
    invoke-static {}, Luh/a;->G()Lbk/a;

    move-result-object p1

    .line 8
    new-instance p2, Lcl/p;

    invoke-direct {p2, p0}, Lcl/p;-><init>(Lcl/q;)V

    .line 9
    iget-object p2, p2, Lk/d;->c:Ljava/lang/Object;

    .line 10
    invoke-virtual {p1, p3, p2}, Lbk/a;->g(Ljava/lang/Object;Ljava/lang/Object;)V

    .line 11
    iget-object p0, p0, Lcl/f;->e:Lcl/g;

    invoke-interface {p0}, Lcl/g;->onCreate()V

    return-void
.end method
