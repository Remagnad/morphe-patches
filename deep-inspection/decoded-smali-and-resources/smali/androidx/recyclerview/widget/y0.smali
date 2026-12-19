.class public final Landroidx/recyclerview/widget/y0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/recyclerview/widget/x0;
.implements Landroidx/recyclerview/widget/n1;


# instance fields
.field public final e:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "com.samsung.android.app.SemExecutableManager$ShortcutQuery"

    .line 3
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Class;

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "forName(CLASS_NAME).getC\u2026OfNulls(0)).newInstance()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v0, p0, Landroidx/recyclerview/widget/y0;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;)V
    .locals 0

    .line 1
    iput-object p1, p0, Landroidx/recyclerview/widget/y0;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static b(III)Landroidx/recyclerview/widget/y0;
    .locals 2

    new-instance v0, Landroidx/recyclerview/widget/y0;

    const/4 v1, 0x0

    invoke-static {p0, p1, v1, p2}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;->obtain(IIZI)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionInfo;

    move-result-object p0

    invoke-direct {v0, p0}, Landroidx/recyclerview/widget/y0;-><init>(Ljava/lang/Object;)V

    return-object v0
.end method

.method public static d(IIIIZ)Landroidx/recyclerview/widget/y0;
    .locals 7

    const/4 v4, 0x0

    new-instance v6, Landroidx/recyclerview/widget/y0;

    move v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v5, p4

    invoke-static/range {v0 .. v5}, Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;->obtain(IIIIZZ)Landroid/view/accessibility/AccessibilityNodeInfo$CollectionItemInfo;

    move-result-object p0

    invoke-direct {v6, p0}, Landroidx/recyclerview/widget/y0;-><init>(Ljava/lang/Object;)V

    return-object v6
.end method


# virtual methods
.method public a()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/y0;->e:Ljava/lang/Object;

    return-object p0
.end method

.method public c(II)V
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/y0;->e:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemMoved(II)V

    return-void
.end method

.method public e()V
    .locals 6

    iget-object p0, p0, Landroidx/recyclerview/widget/y0;->e:Ljava/lang/Object;

    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-string v1, "setQueryFlags"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    sget-object v4, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Object;

    const/16 v2, 0x9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v1, v5

    invoke-virtual {v0, p0, v1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "setQueryFlags: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ShortcutQuery"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void
.end method

.method public i(II)V
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/y0;->e:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeInserted(II)V

    return-void
.end method

.method public n(II)V
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/y0;->e:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2}, Landroidx/recyclerview/widget/k1;->notifyItemRangeRemoved(II)V

    return-void
.end method

.method public p(IILjava/lang/Object;)V
    .locals 0

    iget-object p0, p0, Landroidx/recyclerview/widget/y0;->e:Ljava/lang/Object;

    check-cast p0, Landroidx/recyclerview/widget/k1;

    invoke-virtual {p0, p1, p2, p3}, Landroidx/recyclerview/widget/k1;->notifyItemRangeChanged(IILjava/lang/Object;)V

    return-void
.end method
