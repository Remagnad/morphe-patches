.class public final synthetic Lm6/r;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/google/android/material/chip/SeslExpandableContainer;


# direct methods
.method public synthetic constructor <init>(Lcom/google/android/material/chip/SeslExpandableContainer;I)V
    .locals 0

    iput p2, p0, Lm6/r;->e:I

    iput-object p1, p0, Lm6/r;->h:Lcom/google/android/material/chip/SeslExpandableContainer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget v0, p0, Lm6/r;->e:I

    iget-object p0, p0, Lm6/r;->h:Lcom/google/android/material/chip/SeslExpandableContainer;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    iget-object v0, p0, Lcom/google/android/material/chip/SeslExpandableContainer;->i:Lm6/v;

    iget-boolean p0, p0, Lcom/google/android/material/chip/SeslExpandableContainer;->k:Z

    invoke-virtual {v0, p0}, Lm6/v;->setExpanded(Z)V

    return-void

    :goto_0
    iget-object v0, p0, Lcom/google/android/material/chip/SeslExpandableContainer;->i:Lm6/v;

    iget-boolean p0, p0, Lcom/google/android/material/chip/SeslExpandableContainer;->k:Z

    invoke-virtual {v0, p0}, Lm6/v;->setExpanded(Z)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
