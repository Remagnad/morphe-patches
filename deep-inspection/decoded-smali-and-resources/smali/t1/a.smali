.class public final synthetic Lt1/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/Flow;


# instance fields
.field public final synthetic e:Lp2/e;


# direct methods
.method public synthetic constructor <init>(Lp2/e;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lt1/a;->e:Lp2/e;

    return-void
.end method


# virtual methods
.method public final collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lt1/a;->e:Lp2/e;

    iget-object p0, p0, Lp2/e;->a:Lo2/a;

    iget-object p0, p0, Lo2/a;->b:Landroid/graphics/drawable/Drawable;

    return-object p0
.end method
