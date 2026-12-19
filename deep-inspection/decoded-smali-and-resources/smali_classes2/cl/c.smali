.class public final Lcl/c;
.super Lcl/e;
.source "SourceFile"


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;Ljava/lang/Object;)V
    .locals 2

    invoke-direct {p0, p1, p2}, Lcl/e;-><init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V

    new-instance p1, Lcl/n;

    move-object p2, p3

    check-cast p2, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p2}, Lcl/n;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lcl/f;->e:Lcl/g;

    invoke-static {}, Luh/a;->p()Lbk/a;

    move-result-object p0

    const/4 p1, 0x1

    new-array p2, p1, [Ljava/lang/Class;

    const-class v1, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel$CocktailLoadablePanelListener;

    aput-object v1, p2, v0

    new-instance v1, Lcl/b;

    invoke-direct {v1}, Lcl/b;-><init>()V

    invoke-virtual {p0, p2, p3, v1}, Lbk/a;->f([Ljava/lang/Class;Ljava/lang/Object;Lcl/b;)V

    invoke-static {}, Luh/a;->p()Lbk/a;

    move-result-object p0

    new-array p1, p1, [Ljava/lang/Class;

    const-class p2, Lcom/samsung/android/cocktailbar/AbsCocktailLoadablePanel$OnCocktailClickHandler;

    aput-object p2, p1, v0

    new-instance p2, Lcl/a;

    invoke-direct {p2}, Lcl/a;-><init>()V

    invoke-virtual {p0, p1, p3, p2}, Lbk/a;->h([Ljava/lang/Class;Ljava/lang/Object;Lcl/a;)V

    return-void
.end method
