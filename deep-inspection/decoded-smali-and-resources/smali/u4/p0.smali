.class public final synthetic Lu4/p0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lum/c;


# direct methods
.method public synthetic constructor <init>(ILum/c;)V
    .locals 0

    iput p1, p0, Lu4/p0;->a:I

    iput-object p2, p0, Lu4/p0;->b:Lum/c;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lu4/p0;->a:I

    iget-object p0, p0, Lu4/p0;->b:Lum/c;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/QuickOptionUtilImpl;->b(Ljava/lang/Object;Lum/c;)V

    return-void

    :pswitch_1
    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->b(Ljava/lang/Object;Lum/c;)V

    return-void

    :pswitch_2
    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->a(Ljava/lang/Object;Lum/c;)V

    return-void

    :pswitch_3
    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :goto_0
    invoke-static {p1, p0}, Lcom/honeyspace/ui/common/accessibility/HoneyAccessibilityDelegate;->a(Ljava/lang/Object;Lum/c;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
