namespace ListOfHomeSystem.Models
{
    public class Present
    {
        public int Id { get; set; }
        public string Name { get; set; }
        public string Description { get; set; }
        public string StoreLink { get; set; }
        public decimal Price { get; set; }
        public bool IsReserved { get; set; }
        public int? ReservedByUserId { get; set; }
        public string ReservedByUsername { get; set; }
    }
}
