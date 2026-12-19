.class public final synthetic Lcom/honeyspace/ui/common/model/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Supplier;


# instance fields
.field public final synthetic e:Landroid/content/Context;

.field public final synthetic h:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/model/a;->e:Landroid/content/Context;

    iput p2, p0, Lcom/honeyspace/ui/common/model/a;->h:I

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/model/a;->e:Landroid/content/Context;

    iget p0, p0, Lcom/honeyspace/ui/common/model/a;->h:I

    invoke-static {v0, p0}, Lcom/honeyspace/ui/common/model/WorkProfileStringCache;->a(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
