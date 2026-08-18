export default function AnnouncementBar() {
  const messages = [
    '🍅 Fresh Stock — Ketchup & Sauces Now Available',
    '✨ Free Delivery on Orders Above ₹499',
    '🎁 New Products Added Every Week',
    '💬 Order Directly via WhatsApp — Fast & Easy',
  ]

  // Duplicate for seamless loop
  const all = [...messages, ...messages]

  return (
    <div className="bg-gray-950 text-white text-xs font-medium py-2.5 overflow-hidden relative">
      <div className="flex whitespace-nowrap animate-marquee">
        {all.map((msg, i) => (
          <span key={i} className="mx-10 flex-shrink-0 tracking-wide">{msg}</span>
        ))}
      </div>
    </div>
  )
}
