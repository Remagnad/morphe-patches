.class public abstract Lcl/f;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final h:Z


# instance fields
.field public final a:Landroid/content/Context;

.field public b:Lcom/samsung/android/cocktailbar/Cocktail;

.field public c:Lcl/h;

.field public d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

.field public e:Lcl/g;

.field public f:Z

.field public final g:Ljava/lang/StringBuilder;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    invoke-static {}, Lhi/a;->P0()Z

    move-result v0

    sput-boolean v0, Lcl/f;->h:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput-object v0, p0, Lcl/f;->e:Lcl/g;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcl/f;->f:Z

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcl/f;->g:Ljava/lang/StringBuilder;

    iput-object p1, p0, Lcl/f;->a:Landroid/content/Context;

    iput-object p2, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    return-void
.end method


# virtual methods
.method public a(Lcom/samsung/android/cocktailbar/Cocktail;)V
    .locals 2

    iput-object p1, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    const/4 v0, 0x0

    iget-object v1, p0, Lcl/f;->g:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->setLength(I)V

    const-string v0, "composeView { "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "D="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcl/f;->f:Z

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", LP="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcl/f;->e:Lcl/g;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", @="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    sget-boolean p0, Lcl/f;->h:Z

    if-eqz p0, :cond_0

    const-string p0, ", CI="

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    :cond_0
    return-void
.end method

.method public final b()Lcl/g;
    .locals 0

    iget-object p0, p0, Lcl/f;->e:Lcl/g;

    return-object p0
.end method

.method public abstract c()V
.end method

.method public abstract d(Lcom/samsung/android/cocktailbar/Cocktail;I)V
.end method

.method public e()V
    .locals 2

    sget-boolean v0, Lcl/f;->h:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onDestroy mLoadablePanel="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcl/f;->e:Lcl/g;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ",@="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ",cocktailInfo="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/samsung/android/cocktailbar/Cocktail;->dump()Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p0, "null"

    :goto_0
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "f"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    return-void
.end method

.method public abstract f()V
.end method

.method public final g(Lcl/h;)V
    .locals 1

    iput-object p1, p0, Lcl/f;->c:Lcl/h;

    const v0, 0x7f0a03b8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    iput-object p1, p0, Lcl/f;->d:Lcom/samsung/app/honeyspace/edge/ui/panel/RoundedPanelView;

    return-void
.end method

.method public abstract h(Landroid/content/res/Configuration;)V
.end method
