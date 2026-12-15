      <div class="table-card">
        <?php if ($documentRequests): ?>
          <div class="table-scrollable">
            <ul class="queue-list mb-0">
              <?php foreach ($documentRequests as $request): ?>
                <li class="queue-item" data-search="<?= $esc($request['search_text']) ?>">
                  <span class="resident-avatar"><?= $esc($request['initial']) ?></span>

                  <div class="flex-grow-1" style="min-width: 0;">
                    <div class="d-flex flex-wrap align-items-center gap-2">
                      <span class="fw-semibold"><?= $esc($request['full_name']) ?></span>
                      <span class="badge <?= $esc($request['badge_class']) ?>"><?= $esc($request['status_label']) ?></span>
                    </div>
                    <div class="resident-meta">
                      <?= $esc($request['document_name']) ?> · Qty <?= (int) $request['quantity'] ?> · Ref <?= $esc($request['reference_no']) ?> · <?= $esc($request['resident_code']) ?>
                    </div>
                    <div class="small text-muted mt-1 text-truncate" title="<?= $esc($request['purpose']) ?>">
                      <?= $esc($request['purpose']) ?>
                    </div>
                  </div>

                  <div class="text-end small flex-shrink-0 d-flex flex-column align-items-end gap-2">
                    <div>
                      <div class="fw-semibold"><?= $esc($request['fee_label']) ?></div>
                      <div class="text-muted"><?= $esc(date('M j, Y', strtotime($request['created_at']))) ?></div>
                    </div>

                    <?php if ($request['actions']): ?>
                      <div class="d-flex flex-wrap justify-content-end gap-2">
                        <?php foreach ($request['actions'] as $action): ?>
                          <?php if ($action['status'] === 'released' && $request['requires_payment']): ?>
                            <button type="button"
                                    class="btn btn-sm fw-semibold <?= $esc($action['class']) ?>"
                                    data-claim-open="claim-dialog-<?= (int) $request['id'] ?>">
                              <?= $esc($action['label']) ?>
                            </button>
                          <?php else: ?>
                            <?php
                              $isClaim = $action['status'] === 'released';
                              $confirm = $action['status'] === 'rejected'
                                  ? 'Cancel this document request?'
                                  : ($isClaim ? 'Mark this document as claimed?' : '');
                            ?>
                            <form method="post" action="<?= url('official/document-requests') ?>" class="d-inline"
                              <?= $confirm !== '' ? 'onsubmit="return confirm(\'' . $esc($confirm) . '\');"' : '' ?>>
                              <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">
                              <input type="hidden" name="action" value="<?= $isClaim ? 'claim' : 'status' ?>">
                              <input type="hidden" name="request_id" value="<?= (int) $request['id'] ?>">
                              <input type="hidden" name="status" value="<?= $esc($action['status']) ?>">
                              <input type="hidden" name="tab" value="<?= $esc($documentRequestTab) ?>">
                              <input type="hidden" name="q" value="<?= $esc($documentRequestSearch) ?>">
                              <button type="submit" class="btn btn-sm fw-semibold <?= $esc($action['class']) ?>">
                                <?= $esc($action['label']) ?>
                              </button>
                            </form>
                          <?php endif; ?>
                        <?php endforeach; ?>
                      </div>
                    <?php endif; ?>
                  </div>
                </li>
              <?php endforeach; ?>
            </ul>
          </div>
        <?php else: ?>
          <p class="text-center text-muted py-4 mb-0">
            <?= $documentRequestSearch !== '' ? 'No document requests match your search.' : ($documentRequestArchived ? 'No archived requests yet.' : ($documentRequestTab === 'all' ? 'No document requests yet.' : 'No requests with this status.')) ?>
          </p>
        <?php endif; ?>
      </div>

  <?php foreach ($documentRequests as $request): ?>
    <?php if ($request['status'] === 'ready' && $request['requires_payment']): ?>
      <dialog class="claim-dialog" id="claim-dialog-<?= (int) $request['id'] ?>">
        <form method="post" action="<?= url('official/document-requests') ?>" class="claim-form">
          <input type="hidden" name="csrf_token" value="<?= $esc($csrf) ?>">
          <input type="hidden" name="action" value="claim">
          <input type="hidden" name="request_id" value="<?= (int) $request['id'] ?>">
          <input type="hidden" name="tab" value="<?= $esc($documentRequestTab) ?>">
          <input type="hidden" name="q" value="<?= $esc($documentRequestSearch) ?>">

          <div class="claim-head">
            <div>
              <h6>Payment receipt</h6>
              <small>Ref <?= $esc($request['reference_no']) ?> · <?= $esc($request['document_name']) ?> · Qty <?= (int) $request['quantity'] ?></small>
            </div>
            <button type="button" class="btn-close" data-claim-close aria-label="Close"></button>
          </div>

          <div class="claim-body">
            <div class="receipt-line"><span>Payee</span><strong><?= $esc($officialFullName) ?></strong></div>
            <div class="receipt-line"><span>Amount</span><strong><?= $esc($request['fee_label']) ?></strong></div>
            <div class="receipt-line"><span>Date</span><strong><?= $esc($documentRequestReceiptDate) ?></strong></div>
            <div class="receipt-line"><span>Status</span><strong>Received</strong></div>

            <div class="mt-3">
              <label class="form-label" for="payment-method-<?= (int) $request['id'] ?>">Type of payment</label>
              <select class="form-select" name="payment_method" id="payment-method-<?= (int) $request['id'] ?>">
                <option value="cash">Cash</option>
                <option value="online">Online payment</option>
              </select>
            </div>

            <div class="mt-3">
              <label class="form-label" for="reference-no-<?= (int) $request['id'] ?>">Reference no.</label>
              <input class="form-control" type="text" name="reference_no" id="reference-no-<?= (int) $request['id'] ?>"
                     value="<?= $esc($request['cash_reference']) ?>"
                     data-cash-reference="<?= $esc($request['cash_reference']) ?>"
                     maxlength="80" readonly>
              <div class="form-text">Cash reference is generated automatically. Online payments require the provider's reference number.</div>
            </div>
          </div>

          <div class="claim-foot">
            <button type="button" class="btn btn-light border" data-claim-close>Cancel</button>
            <button type="submit" class="btn btn-success fw-semibold">Submit &amp; archive</button>
          </div>
        </form>
      </dialog>
    <?php endif; ?>
  <?php endforeach; ?>
