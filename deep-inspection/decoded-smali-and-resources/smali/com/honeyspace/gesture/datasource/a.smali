.class public final synthetic Lcom/honeyspace/gesture/datasource/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lum/c;


# direct methods
.method public synthetic constructor <init>(ILum/c;)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/datasource/a;->a:I

    iput-object p2, p0, Lcom/honeyspace/gesture/datasource/a;->b:Lum/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .locals 1

    iget v0, p0, Lcom/honeyspace/gesture/datasource/a;->a:I

    iget-object p0, p0, Lcom/honeyspace/gesture/datasource/a;->b:Lum/c;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, p0}, Lcom/honeyspace/gesture/datasource/TopTaskSource$1$listener$1$onTaskRemoved$1;->a(Ljava/lang/Object;Lum/c;)Z

    move-result p0

    return p0

    :goto_0
    invoke-static {p1, p0}, Lcom/honeyspace/gesture/datasource/TopTaskSourceKt;->a(Ljava/lang/Object;Lum/c;)Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
