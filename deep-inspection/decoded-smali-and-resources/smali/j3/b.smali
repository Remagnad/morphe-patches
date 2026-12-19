.class public final Lj3/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final e:Landroid/view/View;

.field public final synthetic h:Lj3/h;


# direct methods
.method public constructor <init>(Lj3/h;Landroid/view/View;)V
    .locals 0

    iput-object p1, p0, Lj3/b;->h:Lj3/h;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lj3/b;->e:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    iget-object v0, p0, Lj3/b;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    iget-object v2, p0, Lj3/b;->h:Lj3/h;

    if-ne v1, v2, :cond_0

    const/4 v1, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3}, Landroid/view/View;->setLayerType(ILandroid/graphics/Paint;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Lj3/d;

    iget-object v1, v1, Lj3/d;->d:Landroid/graphics/Paint;

    sget-object v3, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {v0, v1}, Ly0/l0;->i(Landroid/view/View;Landroid/graphics/Paint;)V

    :cond_0
    iget-object v0, v2, Lj3/h;->z:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    return-void
.end method
