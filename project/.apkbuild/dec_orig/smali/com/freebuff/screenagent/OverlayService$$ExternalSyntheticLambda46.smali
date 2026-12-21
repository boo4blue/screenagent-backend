.class public final synthetic Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/freebuff/screenagent/ScreenCaptureManager$Listener;


# instance fields
.field public final synthetic f$0:Lcom/freebuff/screenagent/OverlayService;

.field public final synthetic f$1:Lcom/freebuff/screenagent/ScreenCaptureManager;


# direct methods
.method public synthetic constructor <init>(Lcom/freebuff/screenagent/OverlayService;Lcom/freebuff/screenagent/ScreenCaptureManager;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda46;->f$0:Lcom/freebuff/screenagent/OverlayService;

    iput-object p2, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda46;->f$1:Lcom/freebuff/screenagent/ScreenCaptureManager;

    return-void
.end method


# virtual methods
.method public final onStopped()V
    .locals 2

    .line 0
    iget-object v0, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda46;->f$0:Lcom/freebuff/screenagent/OverlayService;

    iget-object v1, p0, Lcom/freebuff/screenagent/OverlayService$$ExternalSyntheticLambda46;->f$1:Lcom/freebuff/screenagent/ScreenCaptureManager;

    invoke-virtual {v0, v1}, Lcom/freebuff/screenagent/OverlayService;->lambda$setupCapture$20$com-freebuff-screenagent-OverlayService(Lcom/freebuff/screenagent/ScreenCaptureManager;)V

    return-void
.end method
