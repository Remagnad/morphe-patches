.class public final synthetic Leb/o1;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/a;


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 6

    const/4 v1, 0x0

    const-class v3, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    const-string v4, "invalidate"

    const-string v5, "invalidate()V"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/honeypots/folder/presentation/OpenFolderCellLayout;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
