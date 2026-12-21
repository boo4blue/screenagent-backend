.class public final synthetic Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda44;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/OverlayService;

.field public final synthetic f$1:[Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/OverlayService;[Ljava/lang/Object;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda44;->f$0:Lcom/freebuff/screenagent/OverlayService;

    iput-object p2, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda44;->f$1:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda44;->f$0:Lcom/freebuff/screenagent/OverlayService;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda44;->f$1:[Ljava/lang/Object;

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/OverlayService;->lambda$getSelectionsSnapshot$31$com-freebuff-screenagent-OverlayService([Ljava/lang/Object;)V

    return-void
.end method
