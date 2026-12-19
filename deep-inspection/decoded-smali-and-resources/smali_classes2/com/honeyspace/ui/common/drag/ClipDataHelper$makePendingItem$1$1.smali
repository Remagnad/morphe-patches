.class final synthetic Lcom/honeyspace/ui/common/drag/ClipDataHelper$makePendingItem$1$1;
.super Lkotlin/jvm/internal/j;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/drag/ClipDataHelper;->makePendingItem(Ljava/lang/String;)Lcom/honeyspace/ui/common/drag/DragInfo;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/j;",
        "Lum/c;"
    }
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/Object;)V
    .locals 6

    const/4 v1, 0x1

    const-class v3, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    const-string v4, "cancelCallBack"

    const-string v5, "cancelCallBack(Z)V"

    move-object v0, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/j;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper$makePendingItem$1$1;->invoke(Z)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Z)V
    .locals 0

    .line 2
    iget-object p0, p0, Lkotlin/jvm/internal/c;->receiver:Ljava/lang/Object;

    check-cast p0, Lcom/honeyspace/ui/common/drag/ClipDataHelper;

    invoke-static {p0, p1}, Lcom/honeyspace/ui/common/drag/ClipDataHelper;->access$cancelCallBack(Lcom/honeyspace/ui/common/drag/ClipDataHelper;Z)V

    return-void
.end method
