using ContactUsMvc.Models;
namespace ContactUsMvc.Data;
public interface IContactRepository { Task<List<Contact>> GetAllAsync(); Task<Contact?> GetByIdAsync(int id); Task<int> InsertAsync(Contact c); Task UpdateAsync(Contact c); Task DeleteAsync(int id); }