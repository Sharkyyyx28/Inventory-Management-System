const express = require('express');
const router = express.Router();
const { estimateDays } = require('../utils/stockEstimator');

router.get('/companies/:company_id/alerts/low-stock', async (req, res) => {
  const { company_id } = req.params;

  try {
    const alerts = await db.query(`SELECT * FROM ...`, [company_id]);

    const formatted = alerts.rows.map(row => ({
      product_id: row.product_id,
      product_name: row.product_name,
      sku: row.sku,
      warehouse_id: row.warehouse_id,
      warehouse_name: row.warehouse_name,
      current_stock: row.current_stock,
      threshold: row.threshold,
      days_until_stockout: estimateDays(row.product_id),
      supplier: {
        id: row.supplier_id,
        name: row.supplier_name,
        contact_email: row.contact_email
      }
    }));

    res.json({
      alerts: formatted,
      total_alerts: formatted.length
    });

  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

module.exports = router;