.class public final synthetic Ly0/e1;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/c;


# static fields
.field public static final e:Ly0/e1;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Ly0/e1;

    invoke-direct {v0}, Ly0/e1;-><init>()V

    sput-object v0, Ly0/e1;->e:Ly0/e1;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    const-string v0, "getParent"

    const-string v1, "getParent()Landroid/view/ViewParent;"

    const/4 v2, 0x1

    const-class v3, Landroid/view/ViewParent;

    invoke-direct {p0, v2, v3, v0, v1}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Landroid/view/ViewParent;

    const-string p0, "p0"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p1}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    return-object p0
.end method
